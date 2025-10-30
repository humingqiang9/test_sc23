#!/usr/bin/env python3
import uuid
import json

# Данные о книге
book_data = {
    'title': 'The Great Gatsby',
    'author': 'F. Scott Fitzgerald',
    'year': 1925,
    'genre': 'Fiction',
    'pages': 180
}

# Генерация случайного имени файла
filename = str(uuid.uuid4()) + '.json'

# Запись данных в JSON-файл
with open(filename, 'w') as f:
    json.dump(book_data, f, indent=2)

print(f'Created file: {filename}')