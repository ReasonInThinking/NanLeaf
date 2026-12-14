<div align="center">
  <img src="logo.png" alt="NanLeaf Logo" width="128" height="128" />
  <h1>NanLeaf</h1>
  <p><strong>Ботаническое рабочее пространство для заметок, фрагментов кода, скетчей и медиа</strong></p>
  <p>
    Нативное десктоп-приложение для Linux на Flutter &amp; GTK без облачных зависимостей — все данные, изображения и резервные копии хранятся локально.
  </p>
</div>

---

## ✨ Возможности

* **Ботанические атмосферы:** мгновенное переключение между тёмными и светлыми палитрами (*Ночной папоротник*, *Кленовый пергамент* и др.) с адаптивным цветом акцентов для каждой категории.
* **Умный редактор и чтение:**
  * Заголовки (`#`, `##`), маркированные (`- `) и нумерованные (`1. `) списки, разделители, `#теги` и интерактивные ссылки.
  * Блоки кода с подсветкой синтаксиса и копированием в один клик.
  * Встроенная доска для быстрых скетчей и рисунков поверх заметок.
  * Вставка локальных изображений, видеофайлов и ссылок.
* **Интерактивное оглавление (`Alt + O`):** боковая панель навигации по разделам открытого листа с синхронным масштабированием шрифта.
* **Глобальный поиск (`Ctrl + F` / `Tab`):** мгновенный поиск по заголовкам, тексту и `#тегам` с клавиатурной навигацией.
* **Режим Zen-чтения (`Alt + Z`):** скрывает боковую панель и фокусирует внимание на тексте.
* **Системный трей и безрамочное окно:** сворачивание в трей по `Ctrl + Q` или кнопке в шапке, плавное изменение размера окна за края и углы.
* **Локальные бэкапы и импорт:** экспорт и восстановление всей базы заметок в один клик.

---

## ⌨️ Горячие клавиши

> Все сочетания клавиш привязаны к физическим клавишам и работают **при любой раскладке клавиатуры** (RU / EN).

### Навигация и поиск

| Сочетание | Действие |
| :--- | :--- |
| **`Ctrl + N`** | Создать новый лист |
| **`Alt + K`** | Создать новую категорию |
| **`Ctrl + F` / `Tab`** | Открыть глобальный поиск |
| **`/`** | Фокус в строку поиска на главной |
| **`Tab` / `Enter`** | Выбор карточки на главной и открытие листа |
| **`Alt + O`** | Открыть / скрыть оглавление листа |
| **`Alt + ←` / `→`** | Перейти к соседнему листу |
| **`Ctrl +` / `−` / `Колесо`** | Изменить масштаб карточек или текста |
| **`Ctrl + Del`** | Удалить выбранный или открытый лист |

### Редактор и окно

| Сочетание | Действие |
| :--- | :--- |
| **`Alt + R`** | Перейти в редактирование / сохранить («Готово») |
| **`Alt + Z`** | Включить / выключить Zen-чтение |
| **`1 – 8`** | Выбор инструмента на доске скетчей |
| **`Ctrl + Z` / `Y`** | Отмена / повтор действия в скетче |
| **`Ctrl + Q`** | Спрятать окно в системный трей |
| **`Ctrl + H`** | Открыть встроенную шпаргалку по клавишам |
| **`Esc`** | Вернуться назад или закрыть модальное окно |

---

## 🚀 Установка в Linux (AppImage)

1. Скачайте свежий **`NanLeaf-x86_64.AppImage`** из раздела [**Releases**](../../releases).
2. Выполните в терминале команду ниже — она сделает файл исполняемым, создаст команду `nanleaf` в `~/.local/bin`, извлечёт иконку и добавит ярлык в меню приложений:

```bash
python3 -c '
import os, glob, shutil, subprocess, tempfile

matches = sorted(glob.glob(os.path.expanduser("~/**/NanLeaf-x86_64.AppImage"), recursive=True))
if not matches:
    print("Файл NanLeaf-x86_64.AppImage не найден в домашней папке")
    exit(1)

app_path = matches.pop(0)
app_dir = os.path.dirname(app_path)
os.chmod(app_path, 0o755)

bin_dir = os.path.expanduser("~/.local/bin")
os.makedirs(bin_dir, exist_ok=True)
bin_file = os.path.join(bin_dir, "nanleaf")
with open(bin_file, "w") as f:
    f.write(f"""#!/bin/sh
nohup env GDK_BACKEND=x11 "{app_path}" >/dev/null 2>&1 &
""")
os.chmod(bin_file, 0o755)

icons_dir = os.path.expanduser("~/.local/share/icons")
os.makedirs(icons_dir, exist_ok=True)
icon_dest = os.path.join(icons_dir, "nanleaf.png")
logo_src = os.path.join(app_dir, "logo.png")

if os.path.exists(logo_src):
    shutil.copy2(logo_src, icon_dest)
else:
    with tempfile.TemporaryDirectory() as tmp:
        subprocess.run([app_path, "--appimage-extract", "nan_leaf.png"], cwd=tmp, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        extracted = os.path.join(tmp, "squashfs-root", "nan_leaf.png")
        if os.path.exists(extracted):
            shutil.copy2(extracted, icon_dest)

desktop_dir = os.path.expanduser("~/.local/share/applications")
os.makedirs(desktop_dir, exist_ok=True)
desktop_file = os.path.join(desktop_dir, "nanleaf.desktop")
with open(desktop_file, "w") as f:
    f.write(f"""[Desktop Entry]
Type=Application
Name=NanLeaf
Comment=Ботанический сад для заметок, кода, скетчей и медиа
Exec={bin_file}
Icon={icon_dest}
Categories=Utility;Office;TextEditor;
Terminal=false
StartupWMClass=nan_leaf
""")
os.chmod(desktop_file, 0o755)

try:
    subprocess.run(["update-desktop-database", desktop_dir], stderr=subprocess.DEVNULL)
except FileNotFoundError:
    pass

for rc in ("~/.bashrc", "~/.zshrc", "~/.profile"):
    rc_path = os.path.expanduser(rc)
    if os.path.exists(rc_path):
        content = open(rc_path).read()
        if ".local/bin" not in content:
            with open(rc_path, "a") as f:
                f.write("\nexport PATH=\"$HOME/.local/bin:$PATH\"\n")

print("Готово! Ярлык создан, запуск из терминала: nanleaf")
'

```

После установки приложение можно запускать из меню программ или командой **`nanleaf`** в терминале.

---

## 🛠️ Сборка из исходников

```bash
flutter pub get
flutter build linux --release
```


---

## ⭐ Поддержка проекта

Если вам понравилось приложение **NanLeaf**, то можете добавить репозиторий в **избранное (Star ⭐)** в правом верхнем углу страницы — это помогает развитию проекта и мотивирует выпускать новые обновления!




