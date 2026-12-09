#!/bin/bash
DIR="$HOME/myfolder"
mkdir -p "$DIR"

printf 'Hello, world!\n%s\n' "$(date '+%Y-%m-%d %H:%M:%S')" > "$DIR/file1.txt"

: > "$DIR/file2.txt"
chmod 777 "$DIR/file2.txt"

LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 20 > "$DIR/file3.txt"
echo >> "$DIR/file3.txt"

: > "$DIR/file4.txt"
: > "$DIR/file5.txt"

echo "Created files in $DIR:"
ls -l "$DIR"
