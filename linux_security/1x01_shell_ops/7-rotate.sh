#!/bin/bash
[ -d "$1" ] || exit 1; mkdir -p "$1/backups"; for file in "$1"/*.log; do [ -f "$file" ] || continue; if [ "$(stat -c%s "$file")" -gt 1024 ]; then gzip -c "$file" > "$1/backups/$(basename "$file").gz" && rm "$file"; else echo "Skipping small file: $(basename "$file")"; fi; done
