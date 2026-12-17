<div align="center">
  <img src="logo.png" alt="NanLeaf Logo" width="120" />
  <h1>🍃 NanLeaf</h1>
  <p><b>Уютное и лёгкое десктоп-приложение для заметок, идей, схем и списков на Linux</b></p>
</div>

**NanLeaf** создан для тех, кто любит порядок, скорость и чистый интерфейс без лишнего визуального шума: все ваши записи хранятся локально, мгновенно открываются и всегда остаются под рукой.

## ✨ Что умеет NanLeaf

* **Живой и понятный редактор:** таблицы, зарисовки, изображения и видео отображаются прямо в потоке текста — вы сразу видите структуру заметки такой, какой она будет при чтении.
* **Наглядные таблицы:** создавайте аккуратные таблицы для сравнения, планов и чек-листов. В каждую ячейку можно добавить текст и быстрый статус (**✅ Готово**, **❌ Отмена**, **⚠️ Внимание**), который легко переключается в один клик даже в режиме просмотра.
* **Встроенная доска скетчей:** рисуйте схемы, стрелки, фигуры и быстрые наброски от руки прямо внутри заметки, не переключаясь в сторонние графические редакторы.
* **Медиа и видеоплеер прямо в заметке:** прикрепляйте изображения с предпросмотром  и добавляйте локальные видео, а для онлайн-роликов (в зависимости от платформы) запускает воспроизведение или аккуратно открывает их в браузере.
* **Гибкое оформление мыслей:** выделяйте главное цветом, оформляйте заголовки, списки, цитаты и блоки кода с подсветкой, а для мгновенной навигации используйте `#теги` и категории.
* **Умные бэкапы без раздувания архивов:** при создании резервной копии NanLeaf упаковывает в единый переносимый комплект не только весь текст, таблицы и скетчи, но и все прикреплённые изображения — при переносе на другой компьютер картинки восстанавливаются автоматически без дублей. При этом видеофайлы не копируются внутрь бэкапа, а сохраняются в виде путей, чтобы резервные копии оставались лёгкими и быстрыми т.е. бэкапа видео нет, сохраняется только путь.
* **Комфорт в любое время суток:** продуманные светлые и тёмные темы, режим Zen-чтения для полного погружения в текст, управление с клавиатуры и встроенная шпаргалка по сочетаниям клавиш (`Ctrl + H`).

---

## 🚀 Быстрая установка в Linux (`AppImage`)

1. Скачайте свежий файл **`NanLeaf-x86_64.AppImage`** из раздела **Releases** и сохраните его в удобную папку внутри домашней директории (например, `~/Apps` или `~/Загрузки`).
2. Выполните в терминале команду ниже — она автоматически найдёт скачанный файл, настроит права запуска, установит иконку и добавит ярлык **NanLeaf** в меню приложений (а также команду `nanleaf` для запуска из терминала):

```bash
python3 -c '
import os, glob, shutil, subprocess, tempfile

matches = sorted(glob.glob(os.path.expanduser("~/**/NanLeaf-x86_64.AppImage"), recursive=True))
if not matches:
    print("Файл NanLeaf-x86_64.AppImage не найден в домашней папке")
    exit(1)

app_path = matches[0]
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
        for candidate in ("nan_leaf.png", "logo.png", ".DirIcon"):
            subprocess.run([app_path, "--appimage-extract", candidate], cwd=tmp, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            extracted = os.path.join(tmp, "squashfs-root", candidate)
            if os.path.exists(extracted):
                shutil.copy(extracted, icon_dest)
                break

desktop_dir = os.path.expanduser("~/.local/share/applications")
os.makedirs(desktop_dir, exist_ok=True)

old_df = os.path.join(desktop_dir, "nanleaf.desktop")
if os.path.exists(old_df):
    os.remove(old_df)

df = os.path.join(desktop_dir, "com.example.nan_leaf.desktop")
with open(df, "w") as f:
    f.write(f"""[Desktop Entry]
Type=Application
Name=NanLeaf
Comment=Минималистичные заметки, скетчи и таблицы
Exec={bin_file}
Icon={icon_dest}
Categories=Utility;Office;
Terminal=false
StartupWMClass=nan_leaf
""")
os.chmod(df, 0o755)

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

print("Готово! Ярлык создан (без дублей), запуск из терминала: nanleaf")
'

```

*(Если команда `nanleaf` не заработала сразу в текущем окне терминала, выполните `source ~/.bashrc` или откройте новую вкладку.)*

---

## 🌱 Открытый исходный код и лицензия

**NanLeaf** — это свободный open-source проект, созданный для удобной и спокойной работы с заметками на Linux. Приложение продолжает развиваться, дополняться новыми функциями и становиться лучше с каждым обновлением.

Весь исходный код открыт: вы можете свободно пользоваться программой, изучать её устройство, предлагать свои идеи, форкать репозиторий и адаптировать проект под себя.

Проект распространяется под открытой лицензией **MIT License** (подробнее в файле `LICENSE`).

