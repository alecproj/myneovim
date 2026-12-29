# Neovim · nvim-dev

Персональный Lua-конфиг для Arch Linux и Ubuntu. Минимум для этого lockfile
[Neovim 0.12.7](https://github.com/mfussenegger/nvim-dap#supported-neovim-versions)
с LuaJIT. Проверено на Arch с 0.13.0. Для [Treesitter main](https://github.com/nvim-treesitter/nvim-treesitter#requirements)
нужны Neovim 0.12+, tree-sitter CLI ≥ 0.26.1, компилятор C, tar и curl.
Проверьте версии в PATH на каждой машине. Нужны также Git, make и ripgrep.
Для иконок пригодится Nerd Font, для системного буфера в Hyprland — wl-clipboard.

## Первый запуск

Выполните из корня checkout. Для уже созданной ссылки достаточно команды запуска.
Команды установки ниже рассчитаны на sh или bash.

```sh
cfg="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$cfg"
ln -sT "$PWD" "$cfg/nvim-dev"
env NVIM_APPNAME=nvim-dev nvim
```

Первый запуск загружает lazy.nvim и плагины из GitHub и Codeberg.
Дождитесь установки в `:Lazy`, выполните `:InstallParsers` и после завершения
перезапустите профиль. Без парсера остаётся обычная подсветка, если она доступна.
Для обновления парсеров используйте `:TSUpdate`.
Для Markdown нужны `markdown` и `markdown_inline`. В каждом буфере сначала
виден исходник. `Space m r` переключает оформление в Normal mode. Строка под
курсором и текст при вводе доступны для правки. Директивы MyST, роли Sphinx
и формулы LaTeX могут остаться исходным текстом. Обработка LaTeX отключена.
В режиме чтения заголовки выделены полужирным, ссылки показаны текстом,
таблицы выровнены, у блоков кода сохранена подсветка языка. Для списков задач
используются обычные `[ ]` и `[x]`. Переключение меняет только отображение.

В fish, bash и tmux запускайте `env NVIM_APPNAME=nvim-dev nvim` из корня проекта.
Проверьте `:lua for _,k in ipairs({"config","data","state","cache"}) do print(vim.fn.stdpath(k)) end`.
lazy и Mason хранятся в data, ShaDa и сессии — в state.

## Рабочее место

- `Space b b` и `Space f b` показывают именованные файловые буферы по времени
  последнего обращения. `Space b i` закрепляет вкладку Bufferline, `Space b <`
  и `Space b >` двигают её. `Space b d` закрывает текущий буфер, `Space b c`
  даёт выбрать один, `Space b C` закрывает справа. Эти действия пропускают
  изменённые и служебные буферы и сохраняют расположение окон.
- `Space a a` добавляет или убирает метку Grapple, `Space a l` открывает список,
  `Space 1`…`Space 5` переходят по номеру. В строке состояния видна звезда
  с номером. Область определяется корнем Git и веткой по текущему каталогу,
  вне Git — каталогом. При смене проекта используйте `:cd` или отдельный запуск.
- `Space s s` сохраняет раскладку в `stdpath('state')/sessions` для текущего
  каталога. Повторная запись требует подтверждения. Для каждой директории
  предусмотрен один снимок на все ветки. Сначала закройте файлы вне каталога.
  `Space s l` восстанавливает снимок вручную и блокируется при несохранённых
  изменениях. Снимок хранит пути и окна. Сохраните нужный текст перед выходом.
  Запуск и выход автоматических сессий не создают. Терминалы из снимка исключены.
- `Space f t` ищет TODO, FIXME, HACK, NOTE и другие пометки с двоеточием через
  Telescope и ripgrep от текущего каталога. Поиск текстовый, возможны совпадения
  внутри строк. `[t` и `]t` переходят между пометками в комментариях с учётом
  Treesitter. `Space l b` показывает диагностику буфера, `Space l p` — все
  известные Neovim диагностики рабочей области. В Trouble используйте
  `j/k`, Enter для перехода и `q` для закрытия.
- В LSP-буфере `Space g d` и `gd` открывают определение через Telescope.
  `Space g f` показывает Git diff файла относительно индекса.
- `Space g n` и `Space g N` выбирают изменение, `Space g p` открывает просмотр,
  `Space g b` показывает автора строки.
  `Space g s` индексирует текущий фрагмент, повтор на staged-фрагменте убирает
  его из индекса. `Space g r` сбрасывает сохранённый фрагмент после подтверждения.
  Коммиты и ветки остаются в Git CLI.
- Для редактора и панелей используется непрозрачная тема OneDark.
  Полоска слева отмечает активный буфер, `+` справа — несохранённые изменения.
  Цвет режима в строке состояния задаёт `lua/config/palette.lua`.

### Командная строка

Нажмите `:` и начните вводить команду. Noice показывает поле сверху, а
nvim-cmp предлагает команды и пути под ним. Проверьте `:set nu` и Tab,
выберите вариант через Tab или Shift-Tab, подтвердите Enter. Стрелка вверх
возвращает предыдущую команду. `:lua`, `:help` и `:!` меняют заголовок.
Поиск `/` и `?` остаётся у нижнего края. Для уведомлений и `vim.ui.input`
используется Snacks.

### Терминалы

Откройте нижнюю панель через `Space t h` или большое окно через `Space t f`.
При повторном вызове откроется последний скрытый терминал.
В верхней строке панели и плавающего окна видны все оболочки ToggleTerm.
Нажатие на имя открывает или скрывает окно.
Для переименования используйте `Space t n`, для выбора по имени — `Space t s`.
Счётчик остаётся доступен, например `2 Space t h`.

| В ToggleTerm | Действие |
|---|---|
| `F4` | Новая оболочка вместо текущей, старая продолжает работать |
| `F6` / `F7` | Следующая / предыдущая оболочка |
| `F8` | Завершить процесс после подтверждения |
| `Ctrl-\` или `F3` | Скрыть окно и оставить процесс |
| `F2`, затем `i` | Войти в Normal mode терминала и вернуться к вводу |

Для двух видимых окон нажмите `Space t a` из редактора при открытой панели.
Из терминала к редактору можно перейти через `F2`, `Ctrl-W k`. Новый shell
стартует в текущем каталоге, запущенный сохраняет свой каталог при `:cd`.

В ToggleTerm одиночный `Ctrl-\` занят скрытием. Если он нужен приложению,
нажмите F2 и выполните `:tunmap <buffer> <C-Bslash>` в этом буфере.
Даже после снятия привязки Neovim обрабатывает `Ctrl-\ Ctrl-N`.
Одиночный `Ctrl-\` в тесте без привязки через tmux до процесса не дошёл.
Ctrl-H/L/K/C передаются приложению. Функциональные клавиши зависят от
эмулятора и tmux. В обычном `:terminal` действуют штатные привязки Neovim.

## Проверка за 5–10 минут

1. В тестовом проекте запустите `env NVIM_APPNAME=nvim-dev nvim`. Откройте
   Markdown с Unicode, списком, таблицей и блоком кода. Нажмите `Space m r`,
   допишите слово, затем Esc, `u` и ещё раз `Space m r`.
2. Откройте три файла, закрепите один, поменяйте порядок и вернитесь через
   `Space b b`. Во втором split измените строку и попробуйте `Space b d`.
   Проверьте текст и окна, отмените свою правку.
3. Пометьте два файла, перейдите через `Space 1` и `Space 2`. Сохраните
   раскладку через `Space s s`. Перезапустите профиль из того же каталога
   без аргументов и восстановите окна через `Space s l`.
4. Откройте два split по инструкции выше, сравните `pwd` и скройте оба
   по очереди. В `Space t f` запустите `cat`, прервите через Ctrl-C.
   Проверьте историю при повторном открытии и возврат фокуса через F3.
5. В тестовом файле добавьте комментарий `TODO: проверить`, сохраните его
   и найдите через `Space f t`. Проверьте превью hunk и два нажатия
   `Space g s` на одном новом изменении, сверяясь с `git diff --cached`.
   Сравните `Space l b` и `Space l p` при наличии диагностик.
6. Сузьте окно до 70 колонок, проверьте активный файл, `Space /`,
   подсказки после `Space t` и читаемость всплывающих окон.

## Инструменты

- Серверы выбираются из доступных в PATH при старте. Достаточно установить нужные
  через систему или `:Mason` и перезапустить профиль. Для C/C++ нужен clangd,
  для Python — pyright и/или ruff, для Lua — lua-language-server.
- DAP читает `.vscode/launch.json` относительно текущего каталога. Для
  `cortex-debug` нужны Node.js, расширение Cortex-Debug (можно через Mason),
  отладчик и сервер выбранного пробника. Для `esp-gdb` задайте исполняемый
  `gdbPath` с поддержкой DAP и `program` с путём к ELF. Пример в
  [конфигурации DAP](lua/plugins/nvim-dap-ui.lua).
- Проверьте `:checkhealth`, `:checkhealth vim.lsp vim.deprecated nvim-treesitter`.
  Графический протокол зависит от терминала. Ruby, Perl и дополнительные
  инструменты Mason нужны только для соответствующих сценариев. В Neovim 0.13
  плагины вызывают устаревшие API (`vim.F.if_nil` и после запуска Compiler
  `vim.validate` в Overseer). Перепроверяйте Compiler и закреплённый Overseer вместе.

### Установка по профилям

Команды для подготовки машины выполняйте самостоятельно по необходимости.
Проверьте `nvim --version` (≥ 0.12.7) и `tree-sitter --version` (≥ 0.26.1).
Если в репозитории Ubuntu версия старее или пакета нет, используйте готовые
архивы [Neovim](https://github.com/neovim/neovim/releases) и
[CLI](https://github.com/tree-sitter/tree-sitter/releases) в пользовательском PATH.
Для поиска нужен ripgrep. Загрузка плагинов и грамматик требует сети при установке.
Фоновая проверка обновлений lazy отключена.

```sh
# Arch, база
sudo pacman -S --needed neovim git make ripgrep gcc tar curl tree-sitter-cli
# Ubuntu, база плюс nvim и tree-sitter подходящей версии
sudo apt install git make ripgrep build-essential tar curl
# Arch, по выбору
sudo pacman -S --needed clang cmake ninja arm-none-eabi-gcc arm-none-eabi-newlib python nodejs
# Ubuntu, по выбору
sudo apt install clangd clang-format cmake ninja-build gcc-arm-none-eabi libnewlib-arm-none-eabi libstdc++-arm-none-eabi-newlib python3-venv nodejs npm
```

Внутри nvim-dev можно выбрать отдельных поставщиков через `:Mason` или
`:MasonInstall pyright ruff debugpy lua-language-server stylua`. Для установки
Pyright через Mason нужны npm и Node.js. Для debugpy нужен Python с venv.
Mason добавляет свой bin в PATH процесса. Проверяйте `:echo exepath('clangd')`
и перезапускайте профиль после установки. Ещё вариант для Python из корня проекта
в sh/bash на обеих системах

```sh
python3 -m venv .venv    # только для нового окружения
.venv/bin/python -m pip install debugpy ruff pyright
env PATH="$PWD/.venv/bin:$PATH" NVIM_APPNAME=nvim-dev nvim
```

### C и C++

Сначала проверьте `:checkhealth vim.lsp` и `:echo exepath('clangd')`.
Для доверенного проекта с Makefiles или Ninja используйте существующую базу
активного target. Команды для отдельного примера с CMake

```sh
cmake --list-presets
# Если подходит существующий configure preset, вместо debug подставьте его имя
cmake --preset debug -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
# Вариант без preset для нового тестового проекта
cmake -S . -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
clangd --check="$PWD/src/main.cpp" --compile-commands-dir="$PWD/build" --query-driver=/usr/bin/arm-none-eabi-gcc,/usr/bin/arm-none-eabi-g++
```

clangd ищет compile_commands.json в родительских каталогах и build. Для
`out/debug`, ESP-IDF или нескольких preset укажите точный binaryDir на один запуск
`env NVIM_CLANGD_BUILD="$PWD/out/debug" NVIM_APPNAME=nvim-dev nvim`.
Путь действует на весь процесс, открывайте один target в одном экземпляре.
При отсутствии файла остаётся обычный поиск clangd. Сверьте строку Compile command
для конкретного .cpp, каталог, -D, -I, -std (возможен стандарт драйвера по умолчанию),
-mcpu, -mthumb, системные include и target. Для заголовка важен выбранный
translation unit. Проверьте проектный .clangd, генерацию заголовков и актуальность
базы после смены preset. Доступ для извлечения include и target есть только у двух
точных системных путей ARM выше. Для другого toolchain сначала проверьте абсолютный
путь и владельца. Подробный вывод доступен через локальный --check, в редакторе
установлен --log=error.

`gd` определение, `gD` декларация, `gy` определение типа, `gi` реализация,
`grr` ссылки, `K` справка, `Ctrl-k` сигнатура, `Space l i/o` входящие/исходящие
вызовы, `Space l h` переключение исходника и заголовка через clangd.
`Ctrl-o` возвращает после перехода. Если Tab совпадает с Ctrl-I,
для движения вперёд выполните `:execute "normal! \<C-I>"`.
Для зависимого вызова в CRTP проверьте также конкретный объект и инстанцирование.
При неизвестном T clangd может показать пустой список или угадать одноимённый метод
другого класса. `Space f S` ищет символы workspace, `Space f s` символы файла,
`Space f w` слово, `Space f g` текст от текущего каталога. `Space f o` открывает
структуру Aerial, `Space l c` переключает до трёх строк контекста Treesitter.

### Python, Lua, Dart и форматирование

Pyright использует basic и настройки проекта (pyrightconfig.json или
`[tool.pyright]` в pyproject.toml). Для мягкого режима проекта можно задать
`typeCheckingMode = "off"`, `reportMissingImports = "error"` и
`reportUndefinedVariable = "error"`. Если Pyright включён, он отвечает за синтаксис
и неопределённые имена. В ответах Ruff отфильтровываются invalid-syntax и F821.
При запуске только с Ruff обе проверки доступны.
Ruff отвечает за lint и organize imports через `Space l a`, Pyright за типы,
импорты модулей и hover. Конфигурация проекта может менять список проверок.
Порядок поиска Python — .venv, venv у корня, VIRTUAL_ENV, CONDA_PREFIX и python3
из PATH. Для нестандартного пути есть `:LspPyrightSetPythonPath /path/bin/python`.
`Space d p` запускает сохранённый Python-файл, `Space d b` ставит breakpoint.
Адаптер ищется в PATH (включая Mason) и рядом с выбранным Python.
Для .vscode/launch.json поддержаны python и debugpy. Запускайте отладку
из доверенного проекта.

`Space l f` вручную форматирует буфер через Conform. C/C++ использует clang-format
с поиском .clang-format от файла вверх, Python — ruff format, Lua — stylua,
Dart — dart format. `:ConformInfo` показывает доступность. Автоформатирование
при записи выключено. Lazydev подгружает библиотеки Neovim для LuaLS.
Для Dart достаточно dart из SDK в PATH. Отдельные интеграции CMake и neotest
имеет смысл добавить при необходимости выбирать пресеты или тесты по имени.
Сборку и задачи пока выполняют Compiler и Overseer. Для shellcheck можно использовать
bash-language-server с установленным shellcheck.

## Перевод

`Space u r` переводит EN → RU, `Space u e` RU → EN. В Normal берётся слово
под курсором, в Visual выделенный фрагмент. Разбираются getActiveConversions,
ADCOverrun и race_condition. Для ввода фразы используйте `Space u R` (EN → RU)
или `Space u E` (RU → EN). Новый запрос отменяет предыдущий, `Space u x`
прерывает ожидание. В окне результата `y` копирует в безымянный регистр,
`q` закрывает окно. Вставить можно обычным `p`. Для переименования остаётся
`Space l n`.

Задайте переменные в окружении перед запуском. Для уже работающего локального
Ollama выберите установленную локальную multilingual instruct модель (для начала
1–4B). Имена видны в `ollama list`. Пример для sh/bash после задания переменной model

```sh
env NVIM_APPNAME=nvim-dev NVIM_OLLAMA_MODEL="$model" NVIM_OLLAMA_URL=http://127.0.0.1:11434 nvim
```

URL опционален, принимаются HTTP на 127.0.0.1 или localhost с портом.
Для HTTP нужен curl с --json (≥ 7.82 для Ollama).
[Ollama generate](https://docs.ollama.com/api/generate) получает до 2048 байт
текста, num_ctx 2048 и num_predict 256, keep_alive 0 освобождает модель
после ответа. Холодный запуск на CPU может занять время. Таймаут 15 с
меняется через `:lua vim.g.translate_timeout_ms = 30000`. Отмена останавливает
клиент. Сервер может закончить ранее принятый запрос. Проверяйте термины вручную.

Приоритет у `NVIM_TRANSLATE_CMD`. Укажите абсолютный путь к локальному
исполняемому файлу без shell-аргументов. Он получает коды исходного и целевого
языка в argv, UTF-8 во stdin, возвращает перевод в stdout и код 0.
Пример для отдельного venv для Argos. После установки библиотеки отдельно добавьте оба пакета
ru→en и en→ru через [Argos Translate](https://github.com/argosopentech/argos-translate#python-library)

```sh
python3 -m venv ~/.venvs/argos
~/.venvs/argos/bin/pip install argostranslate
cat > ~/.venvs/argos/bin/translate-local <<'PY'
#!/bin/sh
exec "$(dirname "$0")/python" -c 'import sys, argostranslate.translate as t
print(t.translate(sys.stdin.read(), sys.argv[1], sys.argv[2]))' "$@"
PY
chmod +x ~/.venvs/argos/bin/translate-local
env NVIM_TRANSLATE_CMD="$HOME/.venvs/argos/bin/translate-local" NVIM_APPNAME=nvim-dev nvim
```

Без локальной настройки или при ошибке появляется выбор с исходным текстом.
Только `Translate online` отправляет показанный фрагмент через HTTPS GET
в [MyMemory](https://mymemory.translated.net/doc/spec.php). Текст входит в URL
и может сохраняться сервисом. Для закрытого кода выбирайте Cancel.
Лимит q — 500 байт UTF-8, [анонимная квота](https://mymemory.translated.net/doc/usagelimits.php)
5000 символов в сутки. Запросы выполняются по одному, без автоматического
разбиения и повторной отправки. Локальные команды и модель выбирайте с учётом
их собственной политики доступа к сети.

Для проверки командного протокола подойдёт временный скрипт с
`printf '%s → %s ' "$1" "$2"` и `cat`. Он возвращает исходную строку
и направление. Для проверки таймаута замените тело на `exec sleep 20`.
Проверяйте выбор онлайн на общедоступном тексте.

## Откат пробного профиля

Закройте nvim-dev и запускайте обычный `nvim`. Чтобы отключить ссылку,
выполните из checkout в sh/bash

```sh
link="${XDG_CONFIG_HOME:-$HOME/.config}/nvim-dev"
if [ -L "$link" ] && [ "$(readlink -f "$link")" = "$PWD" ]; then
  unlink "$link"
fi
```

Данные nvim-dev сохраняются. Для сравнения с этапом 2 можно создать отдельный
checkout командой `git worktree add --detach ../nvim-stage2 ccc56df` и направить
на него ссылку nvim-dev после закрытия профиля.

## Воспроизводимость

`:Lazy restore` восстанавливает ревизии из lazy-lock.json. Обновляйте выбранный
плагин через `:Lazy update <имя>`, проверяйте diff lockfile, запуск и затронутые
команды, коммитьте проверенный lockfile. Парсеры обновляются отдельно.

Leader — пробел. [Справка](KEYMAPS.md) открывается и закрывается через Space /.
`make keymaps` читает объявления клавиш без установки плагинов, записи ShaDa
и запуска серверов. Space W сохраняет и закрывает окно, grr показывает ссылки
в LSP-буфере. В терминалах с общим кодом Tab и Ctrl-I используйте Space b n
для следующего буфера и учитывайте, что Tab переключает буферы.
