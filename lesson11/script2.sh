#!/bin/bash
# script2.sh - обрабатывает файлы в ~/myfolder:
# считает файлы, меняет права file2, удаляет пустые, оставляет в остальных первую строку.
# Если папки нет или файлов нет, завершается без ошибки.

set -u

# --- Константы ---
readonly TARGET_DIR="${HOME}/myfolder"
readonly FILE_PERMS="${TARGET_DIR}/file2.txt"
readonly PERMS_NEW=664

readonly EXIT_OK=0
readonly EXIT_ERROR=1

# Печатает количество обычных файлов в папке.
count_files() {
    local total
    total=$(find "${TARGET_DIR}" -maxdepth 1 -type f | wc -l)
    echo "Files in ${TARGET_DIR}: ${total}"
}

# Меняет права file2 на 664, если файл ещё существует.
fix_permissions() {
    [[ -f "${FILE_PERMS}" ]] || return "${EXIT_OK}"
    chmod "${PERMS_NEW}" "${FILE_PERMS}" || return "${EXIT_ERROR}"
}

# Находит и удаляет пустые файлы одним вызовом find.
remove_empty_files() {
    echo "Empty files removed:"
    find "${TARGET_DIR}" -maxdepth 1 -type f -empty -print -delete \
        || return "${EXIT_ERROR}"
}

# Оставляет в каждом файле только первую строку (один вызов sed на все файлы).
keep_first_line() {
    find "${TARGET_DIR}" -maxdepth 1 -type f -exec sed -i '2,$d' {} + \
        || return "${EXIT_ERROR}"
}

main() {
    if [[ ! -d "${TARGET_DIR}" ]]; then
        echo "Folder ${TARGET_DIR} does not exist, nothing to do."
        return "${EXIT_OK}"
    fi

    count_files
    fix_permissions     || { echo "Error: chmod failed" >&2; return "${EXIT_ERROR}"; }
    remove_empty_files  || { echo "Error: delete failed" >&2; return "${EXIT_ERROR}"; }
    keep_first_line     || { echo "Error: trim failed" >&2; return "${EXIT_ERROR}"; }

    echo "Result:"
    ls -l "${TARGET_DIR}"
    return "${EXIT_OK}"
}

main "$@"
exit $?
