#!/bin/bash
# script1.sh - создаёт папку ~/myfolder и пять файлов по условию задания.
# Повторный запуск безопасен: папка не пересоздаётся, файлы перезаписываются.

set -u

# --- Константы ---
readonly TARGET_DIR="${HOME}/myfolder"
readonly FILE_GREETING="${TARGET_DIR}/file1.txt"
readonly FILE_PERMS="${TARGET_DIR}/file2.txt"
readonly FILE_RANDOM="${TARGET_DIR}/file3.txt"
readonly EMPTY_FILES=("${TARGET_DIR}/file4.txt" "${TARGET_DIR}/file5.txt")
readonly GREETING="Hello, world!"
readonly DATE_FORMAT="+%Y-%m-%d %H:%M:%S"
readonly RANDOM_LENGTH=20
readonly PERMS_OPEN=777

readonly EXIT_OK=0
readonly EXIT_ERROR=1

# Создаёт рабочую папку (не падает, если она уже есть).
create_folder() {
    mkdir -p "${TARGET_DIR}" || return "${EXIT_ERROR}"
}

# Файл 1: приветствие и текущая дата со временем.
create_greeting_file() {
    printf '%s\n%s\n' "${GREETING}" "$(date "${DATE_FORMAT}")" > "${FILE_GREETING}" \
        || return "${EXIT_ERROR}"
}

# Файл 2: пустой, права 777.
create_open_perms_file() {
    : > "${FILE_PERMS}" || return "${EXIT_ERROR}"
    chmod "${PERMS_OPEN}" "${FILE_PERMS}" || return "${EXIT_ERROR}"
}

# Файл 3: одна строка из RANDOM_LENGTH случайных символов.
create_random_file() {
    LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c "${RANDOM_LENGTH}" > "${FILE_RANDOM}"
    echo >> "${FILE_RANDOM}" || return "${EXIT_ERROR}"
}

# Файлы 4 и 5: пустые.
create_empty_files() {
    local file
    for file in "${EMPTY_FILES[@]}"; do
        : > "${file}" || return "${EXIT_ERROR}"
    done
}

main() {
    create_folder            || { echo "Error: cannot create ${TARGET_DIR}" >&2; return "${EXIT_ERROR}"; }
    create_greeting_file     || { echo "Error: file1 failed" >&2; return "${EXIT_ERROR}"; }
    create_open_perms_file   || { echo "Error: file2 failed" >&2; return "${EXIT_ERROR}"; }
    create_random_file       || { echo "Error: file3 failed" >&2; return "${EXIT_ERROR}"; }
    create_empty_files       || { echo "Error: files 4-5 failed" >&2; return "${EXIT_ERROR}"; }

    echo "Created files in ${TARGET_DIR}:"
    ls -l "${TARGET_DIR}"
    return "${EXIT_OK}"
}

main "$@"
exit $?
