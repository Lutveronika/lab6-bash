#!/bin/bash

# Скрипт для рекурсивной замены строки в .txt файлах
# Использование: ./replace_in_txt.sh <директория> <old_string> <new_string>

# Проверка количества аргументов
if [ $# -ne 3 ]; then
    echo "Ошибка: неверное количество аргументов."
    echo "Использование: $0 <директория> <old_string> <new_string>"
    exit 1
fi

TARGET_DIR="$1"
OLD_STR="$2"
NEW_STR="$3"

# Проверка существования директории
if [ ! -d "$TARGET_DIR" ]; then
    echo "Ошибка: директория '$TARGET_DIR' не существует."
    exit 1
fi

# Проверка, что old_string не пустая
if [ -z "$OLD_STR" ]; then
    echo "Ошибка: old_string не может быть пустой."
    exit 1
fi

echo "Поиск .txt файлов в: $TARGET_DIR"
echo "Замена '$OLD_STR' → '$NEW_STR'"

# Поиск всех .txt файлов рекурсивно
find "$TARGET_DIR" -type f -name "*.txt" | while read -r file; do
    echo "Обработка: $file"

    # Выполнение замены через sed
    sed -i "s/$OLD_STR/$NEW_STR/g" "$file"

    # Проверка успешности операции
    if [ $? -eq 0 ]; then
        echo "  ✅ Замена выполнена"
    else
        echo "  ❌ Ошибка при обработке $file"
    fi
done

echo "Готово!"
