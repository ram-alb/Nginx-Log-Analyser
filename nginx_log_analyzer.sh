#!/bin/bash
set -euo pipefail

TOP_N=5

usage() {
    cat <<EOF
Usage: $(basename "$0") [options] <log_file>

Analyze nginx access log and show top $TOP_N statistics.

Options:
  -h, --help    Show this help message

Examples:
  $(basename "$0") /var/log/nginx/access.log
  $(basename "$0") ./my.log
EOF
}

for arg in "$@"; do
    case "$arg" in
        -h|--help) usage; exit 0 ;;
        -*) echo "Unknown option: $arg" >&2; usage >&2; exit 1 ;;
    esac
done

if [[ $# -eq 0 ]]; then
    echo "Usage $(basename "$0") <log_file>" >&2
    exit 1
fi

log="$1"

if [[ ! -f "$log" ]]; then
    echo "Error: file '$log' not found" >&2
    exit 1
fi

print_top5() {
    local title="$1"
    echo "$title"
    sort | uniq -c | sort -nr | head -n 5 |
        while read -r count value; do
            echo "$value - $count requests"
        done || true
    echo ""
}

awk '{print $1}' "$log" |
    print_top5 "Top $TOP_N IP addresses with the most requests:"

awk -F'"' '{print $2}' "$log" | awk '{print $2}' |
    print_top5 "Top $TOP_N most requested paths:"

awk -F'"' '{print $3}' "$log" | awk '{print $1}' |
    print_top5 "Top $TOP_N response status codes:"

awk -F'"' '{print $(NF-1)}' "$log" |
    print_top5 "Top $TOP_N user agents:"

