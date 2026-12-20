#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/../.." && pwd)"
openscad="${OPENSCAD:-openscad}"
image_width=1000
image_height=700
selected_project=""
config_override=""
output_override=""

usage() {
    cat <<'EOF'
Usage: ./dev/scripts/update_screenshots.sh [options] [part ...]

Discover main.scad entrypoints recursively under projects/. A full run renders
the default layout and every part, then updates leaf and ancestor READMEs.
Part arguments update only matching previews, without changing READMEs.

Options:
  -p DIR   Update one subproject (path relative to the current directory)
  -c FILE  Override camera config (requires -p)
  -o DIR   Override screenshot output directory (requires -p)
  -w NUM   Image width (default: 1000)
  -H NUM   Image height (default: 700)
  -h       Show this help
EOF
}

while getopts "p:c:o:w:H:h" opt; do
    case "$opt" in
        p) selected_project="$(realpath "$OPTARG")" ;;
        c) config_override="$(realpath "$OPTARG")" ;;
        o) output_override="$(realpath -m "$OPTARG")" ;;
        w) image_width="$OPTARG" ;;
        H) image_height="$OPTARG" ;;
        h) usage; exit 0 ;;
        *) usage; exit 2 ;;
    esac
done
shift "$((OPTIND - 1))"

if [[ ! "$image_width" =~ ^[1-9][0-9]*$ || ! "$image_height" =~ ^[1-9][0-9]*$ ]]; then
    echo "Image dimensions must be positive integers." >&2
    exit 2
fi
if [[ -z "$selected_project" && ( -n "$config_override" || -n "$output_override" ) ]]; then
    echo "-c and -o require -p." >&2
    exit 2
fi
if ! command -v "$openscad" >/dev/null 2>&1; then
    echo "OpenSCAD is not installed or is not on PATH: $openscad" >&2
    exit 1
fi

projects=()
if [[ -n "$selected_project" ]]; then
    if [[ "$selected_project" != "$repo_root/projects/"* || ! -f "$selected_project/src/scad/main.scad" ]]; then
        echo "Not a subproject entrypoint: $selected_project" >&2
        exit 2
    fi
    projects=("$selected_project")
else
    while IFS= read -r -d '' source_file; do
        projects+=("${source_file%/src/scad/main.scad}")
    done < <(find "$repo_root/projects" -path '*/src/scad/main.scad' -type f -print0 | sort -z)
fi
if ((${#projects[@]} == 0)); then
    echo "No subproject entrypoints found." >&2
    exit 1
fi

declare -A project_parts=()
declare -A known_parts=()
for project in "${projects[@]}"; do
    metadata="$("$openscad" --export-format=echo -o - -D 'action="echovars"' -D 'echovars=["PARTS"]' "$project/src/scad/main.scad")"
    if [[ ! "$metadata" =~ ^ECHO:\ PARTS\ =\ \[(.*)\]$ ]]; then
        echo "Could not discover parts from $project/src/scad/main.scad" >&2
        exit 1
    fi
    read -r -a parts <<< "$(tr -d '"' <<< "${BASH_REMATCH[1]}" | tr ',' ' ')"
    if ((${#parts[@]} == 0)); then
        echo "No parts defined in $project/src/scad/main.scad" >&2
        exit 1
    fi
    project_parts["$project"]="${parts[*]}"
    for part in "${parts[@]}"; do known_parts["$part"]=1; done
done
for requested_part in "$@"; do
    if [[ -z "${known_parts[$requested_part]:-}" ]]; then
        echo "Unknown part: $requested_part" >&2
        exit 2
    fi
done

update_readme() {
    local readme_dir="$1" project="$2" output_dir="$3"
    shift 3
    local readme="$readme_dir/README.md"
    [[ -f "$readme" ]] || return 0
    local image_dir suffix="" gallery temporary_readme update_parts=false
    image_dir="$(realpath --relative-to="$readme_dir" "$output_dir")"
    if [[ "$readme_dir" == "$project" ]]; then
        update_parts=true
    else
        suffix=" $(realpath --relative-to="$readme_dir" "$project")"
    fi
    local start_marker="<!-- screenshots:start$suffix -->"
    local end_marker="<!-- screenshots:end$suffix -->"
    gallery="$start_marker"$'\n'"![All parts]($image_dir/$layout_image)"$'\n'"$end_marker"
    temporary_readme="$(mktemp "$readme_dir/.readme.XXXXXX")"
    awk -v gallery="$gallery" -v start_marker="$start_marker" -v end_marker="$end_marker" \
        -v update_parts="$update_parts" -v part_names="$*" -v image_dir="$image_dir" '
        BEGIN { split(part_names, names, " "); for (name_index in names) parts[names[name_index]]=1 }
        $0 == start_marker { print gallery; in_gallery=1; found=1; next }
        $0 == end_marker { in_gallery=0; next }
        in_gallery { next }
        pending {
            if (/^!\[/) sub(/\]\([^)]*\)$/, "](" image_dir "/" pending ".png)")
            pending=""
        }
        update_parts == "true" && /^<!-- screenshot:.* -->$/ {
            part=$0; sub(/^<!-- screenshot:/, "", part); sub(/ -->$/, "", part)
            if (part in parts) pending=part
        }
        { print }
        END { if (!found) print "\n" gallery }
    ' "$readme" > "$temporary_readme"
    chmod --reference="$readme" "$temporary_readme"
    mv "$temporary_readme" "$readme"
}

render_image() {
    local output_file="$1" camera="$2" selection="$3"
    local camera_args=(--viewall --autocenter)
    local render_args=(--render)
    if [[ -n "$camera" ]]; then camera_args=(--camera="$camera"); fi
    if [[ "${4:-render}" == preview ]]; then render_args=(--preview); fi
    echo "Generating $output_file"
    "$openscad" "${render_args[@]}" "${camera_args[@]}" --projection=p \
        --imgsize="$image_width,$image_height" -o "$output_file" \
        -D 'layout="default"' -D "parts=[$selection]" src/scad/main.scad
}

update_project() (
    project="$1"
    shift
    read -r -a parts <<< "${project_parts[$project]}"
    config_file="${config_override:-$project/screenshots.conf}"
    if [[ ! -f "$config_file" ]]; then
        echo "Screenshot config not found: $config_file" >&2
        exit 1
    fi
    source "$config_file"
    layout_image="${layout_image:-layout.png}"
    read -r -a parts <<< "${project_parts[$project]}"
    output_dir="${output_override:-$project/screenshots}"
    mkdir -p "$output_dir"
    cd "$project"
    if (($# == 0)); then
        selection="$(printf '"%s",' "${parts[@]}")"
        layout_mode=render
        if ((${#parts[@]} > 1)) && [[ "${layout_render:-false}" != true ]]; then layout_mode=preview; fi
        render_image "$output_dir/$layout_image" "${part_layout:-}" "$selection" "$layout_mode"
    fi
    for part in "${parts[@]}"; do
        if (($#)); then
            requested=false
            for requested_part in "$@"; do
                if [[ "$part" == "$requested_part" ]]; then requested=true; break; fi
            done
            [[ "$requested" == true ]] || continue
        fi
        config_name="part_${part}"
        render_image "$output_dir/$part.png" "${!config_name:-}" "\"$part\""
    done
    if (($# == 0)); then
        readme_dir="$project"
        while :; do
            update_readme "$readme_dir" "$project" "$output_dir" "${parts[@]}"
            [[ "$readme_dir" == "$repo_root" ]] && break
            readme_dir="$(dirname "$readme_dir")"
        done
    fi
)

for project in "${projects[@]}"; do update_project "$project" "$@"; done