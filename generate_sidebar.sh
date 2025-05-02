#!/bin/bash

# Define the wiki directory
WIKI_DIR="/Users/jack/Documents/aesthetic.wiki"
OUTPUT_FILE="${WIKI_DIR}/_Sidebar.md"

# Create the header
cat > "$OUTPUT_FILE" << EOF
## Aesthetic Wiki

- [Home](Home)

### Development

EOF

# First category: Development
development_files=("Application-Development.md" "Theme-Development.md" "Tools-and-Utilities.md" "muOS-System-Information.md")

for file in "${development_files[@]}"; do
    if [ -f "$WIKI_DIR/$file" ]; then
        filename=$(basename "$file" .md)
        display_name=$(echo "$filename" | sed 's/-/ /g')
        
        echo "- [$display_name]($filename)" >> "$OUTPUT_FILE"
        
        # Extract headings (level 2) for sub-items - filter out headings that start with ###
        sections=$(grep "^## " "$WIKI_DIR/$file" | sed 's/^## //' | grep -v "^###")
        
        if [ -n "$sections" ]; then
            while IFS= read -r section; do
                # Create anchor - lowercase and replace spaces with hyphens
                anchor=$(echo "$section" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')
                # For link, escape parentheses in the section text
                link_section=$(echo "$section" | sed 's/(/\\(/g' | sed 's/)/\\)/g')
                echo "  - [$section]($filename#$anchor)" >> "$OUTPUT_FILE"
            done <<< "$sections"
        fi
    fi
done

# Second category: Assets & Resources
cat >> "$OUTPUT_FILE" << EOF

### Assets & Resources

EOF

resource_files=("Fonts.md" "Glyphs.md" "Images.md")

for file in "${resource_files[@]}"; do
    if [ -f "$WIKI_DIR/$file" ]; then
        filename=$(basename "$file" .md)
        display_name=$(echo "$filename" | sed 's/-/ /g')
        
        echo "- [$display_name]($filename)" >> "$OUTPUT_FILE"
        
        # Extract headings (level 2) for sub-items - filter out headings that start with ###
        sections=$(grep "^## " "$WIKI_DIR/$file" | sed 's/^## //' | grep -v "^###")
        
        if [ -n "$sections" ]; then
            while IFS= read -r section; do
                # Create anchor - lowercase and replace spaces with hyphens
                anchor=$(echo "$section" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')
                # For link, escape parentheses in the section text
                link_section=$(echo "$section" | sed 's/(/\\(/g' | sed 's/)/\\)/g')
                echo "  - [$section]($filename#$anchor)" >> "$OUTPUT_FILE"
            done <<< "$sections"
        fi
    fi
done

echo >> "$OUTPUT_FILE"

echo "Sidebar generated at $OUTPUT_FILE" 