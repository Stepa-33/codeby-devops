#!/bin/bash
DIR="$HOME/myfolder"

if [ ! -d "$DIR" ]; then
    echo "Folder $DIR does not exist, nothing to do."
    exit 0
fi

count=$(find "$DIR" -maxdepth 1 -type f | wc -l)
echo "Files in $DIR: $count"

if [ -f "$DIR/file2.txt" ]; then
    chmod 664 "$DIR/file2.txt"
fi

echo "Empty files to delete:"
find "$DIR" -maxdepth 1 -type f -empty -print -delete

for f in "$DIR"/*; do
    [ -f "$f" ] || continue
    sed -i '2,$d' "$f"
done

echo "Result:"
ls -l "$DIR"
