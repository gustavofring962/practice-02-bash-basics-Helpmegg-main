#!/bin/bash


if [ "$#" -ne 3 ]; then
    echo "Помилка: Необхідно передати рівно три аргументи." >&2
    echo "Використання: $0 <каталог> <старе_розширення> <нове_розширення>" >&2
    exit 1
fi


DIRECTORY="$1"
OLD_EXT="$2"
NEW_EXT="$3"


if [ ! -d "$DIRECTORY" ]; then
    echo "Помилка: Каталог '$DIRECTORY' не знайдено." >&2
    exit 1
fi


for old_filename in "$DIRECTORY"/*."$OLD_EXT"; do

    if [ -f "$old_filename" ]; then

        new_filename="${old_filename%.*}.$NEW_EXT"


        mv "$old_filename" "$new_filename"
        echo "Переіменовую $old_filename на $new_filename"
    fi
done
