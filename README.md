#  SWISS Multi-Tool Manager

<img width="379" height="341" alt="screenshot-2026-12-01_15-32-44" src="https://github.com/user-attachments/assets/f9668713-527b-4b60-a0f2-0a6649596909" />


**ENGLISH**

# Swiss Army Knife for Your Terminal

A single Bash script that combines several useful file-system utilities. No more remembering complex `find` or `chmod` flags — everything is intuitive and collected in one place.

##  Features (Modules)

The project consists of three independent modules accessible through the main menu:

### 1. Rights Manager (Permission Management)
*   Built-in cheat sheet for the main numeric permission codes (777, 755, 700, etc.) with plain-language explanations.
*   Quickly apply access permissions (`chmod`).
*   Supports both individual files and directories (recursive permission application via `-R`).

### 2. Hex Viewer (Hex Viewing)
*   View file contents in hexadecimal format.
*   Automatic detection of file encoding and conversion to UTF-8 for correct text display (using `iconv`).
*   Output with offsets, hex code, and text representation.

### 3. File Search
A convenient wrapper around the `find` utility. Allows searching for files and directories by:
*   **Name** (`file`).
*   **Extension** (`ext`).
*   **Modification time** (`time`) — within the last N days or after a specific date.
*   **Size** (`size`) — in `find` format (`+10M`, `-1G`, `1024c`).
*   **Permissions** (`perm`) — in `find` format (`644`, `755`).
*   **Empty** - Searching for empty files

---

## 🚀 Installation and Launch

The project requires no dependency installation (standard Linux utilities are used).

1. Clone the repository:
   ```bash
   git clone https://github.com/Roflostroy/SWISS.git
   ```
**РУССКИЙ**

**Швейцарский нож для вашего терминала.** 
Единый Bash-скрипт, который объединяет в себе несколько полезных утилит для работы с файловой системой. Больше не нужно вспоминать сложные флаги `find` или `chmod` — всё интуитивно понятно и собрано в одном месте.

##  Возможности (Модули)

Проект состоит из трёх независимых модулей, доступных через главное меню:

### 1. Rights Manager (Управление правами)
*   Встроенная шпаргалка по основным цифровым кодам прав (777, 755, 700 и др.) с объяснением на человеческом языке.
*   Быстрое применение прав доступа (`chmod`).
*   Поддержка как отдельных файлов, так и директорий (с рекурсивным применением прав через `-R`).

### 2. Hex Viewer (Hex-просмотр)
*   Просмотр содержимого файлов в шестнадцатеричном виде.
*   Автоматическое определение кодировки файла и конвертация в UTF-8 для корректного отображения текста (с использованием `iconv`).
*   Вывод с адресами смещения, hex-кодом и текстовым представлением.

### 3. File Search (Поиск файлов)
Удобная обертка над утилитой `find`. Позволяет искать файлы и каталоги по:
*   **Имени** (`file`).
*   **Расширению** (`ext`).
*   **Времени изменения** (`time`) — за последние N дней или после конкретной даты.
*   **Размеру** (`size`) — в формате `find` (+10M, -1G, 1024c).
*   **Правам доступа** (`perm`) — в формате `find` (644, 755).
*   **Пустым файлам** - поиск пустых файлов и каталогов

---

##  Установка и запуск

Проект не требует установки зависимостей (используются стандартные утилиты Linux).

1. Клонируйте репозиторий:
   ```bash
   git clone https://github.com/Roflostroy/SWISS.git

