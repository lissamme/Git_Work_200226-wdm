#!/bin/bash
files=("$source_directory"/*."$file_extension")

for file in "${files[@]}"; do
    filename=$(basename "$file" ".$file_extension")

    cp "$file" "$target_directory/$filename.$new_file_extension"

    echo "Скопирован файл: $(basename "$file") > $filename.$new_file_extension"
done

