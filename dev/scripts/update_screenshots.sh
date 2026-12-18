#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd "$script_dir/../.." && pwd)"
image_width=1000
image_height=700

usage() {
    cat <<'EOF'
Usage: ./dev/scripts/update_screenshots.sh [options] [part ...]

Finds screenshots.conf recursively under projects/ and generates screenshots
inside each subproject directory.

Options:
  -w NUM   Image width (default: 1000)
  -H NUM   Image height (default: 700)
EOF
}

while getopts "w:H:" opt; do
    case "$opt" in
        w) image_width="$OPTARG" ;;
        H) image_height="$OPTARG" ;;
        *) usage; exit 2 ;;
    esac
done
shift "$((OPTIND - 1))"

if ! command -v openscad >/dev/null 2>&1; then
    echo "OpenSCAD is not installed or is not on PATH." >&2
    exit 1
fi

config_files=()
while IFS= read -r -d '' config_file; do
    config_files+=("$config_file")
done < <(find "$project_root/projects" -type f -name screenshots.conf -print0 | sort -z)

if ((${#config_files[@]} == 0)); then
    echo "No projects/screenshots.conf files found." >&2
    exit 1
fi

for config_file in "${config_files[@]}"; do
    subproject_dir="$(cd "$(dirname "$config_file")" && pwd)"
    unset parts
    source "$config_file"

    if ! declare -p parts >/dev/null 2>&1; then
        echo "Missing parts list in $config_file" >&2
        exit 1
    fi

    subproject_output="$subproject_dir/screenshots"
    mkdir -p "$subproject_output"

    cd "$subproject_dir"
    for part in "${parts[@]}"; do
        if (($#)); then
            requested=false
            for requested_part in "$@"; do
                if [[ "$part" == "$requested_part" ]]; then
                    requested=true
                    break
                fi
            done
            [[ "$requested" == true ]] || continue
        fi

        if [[ ! -f "$subproject_dir/$part" ]]; then
            echo "OpenSCAD source not found: $subproject_dir/$part" >&2
            exit 1
        fi

        part_name="${part##*/}"
        part_name="${part_name%.scad}"
        config_name="part_${part_name//[^a-zA-Z0-9]/_}"
        camera="${!config_name:-0,0,0,55,0,35,400}"
        output_file="$subproject_output/$part_name.png"

        echo "Generating $output_file"
        openscad \
            --render \
            --camera="$camera" \
            --projection=p \
            --imgsize="$image_width,$image_height" \
            -o "$output_file" \
            "$part"
    done
done
