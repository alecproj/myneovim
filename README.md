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
Для обновления парсеров используйте `:TSUpdate`. LaTeX обслуживает VimTeX
с latexmk, XeLaTeX и Zathura. Рендер Markdown включается через Space m r.

В fish, bash и tmux запускайте `env NVIM_APPNAME=nvim-dev nvim` из корня проекта.
Проверьте `:lua for _,k in ipairs({"config","data","state","cache"}) do print(vim.fn.stdpath(k)) end`.
lazy и Mason хранятся в data, ShaDa в state. Для ручных сессий используйте
`:execute 'mksession ' .. fnameescape(stdpath('state') .. '/work.vim')`
и аналогично `:execute 'source ' .. fnameescape(stdpath('state') .. '/work.vim')`.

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

## Воспроизводимость

`:Lazy restore` восстанавливает ревизии из lazy-lock.json. Обновляйте выбранный
плагин через `:Lazy update <имя>`, проверяйте diff lockfile, запуск и затронутые
команды, коммитьте проверенный lockfile. Парсеры обновляются отдельно.

Leader — пробел. [Справка](KEYMAPS.md) открывается и закрывается через Space /.
`make keymaps` читает объявления клавиш без установки плагинов, записи ShaDa
и запуска серверов. Space W сохраняет и закрывает окно, grr показывает ссылки
в LSP-буфере. В терминалах с общим кодом Tab и Ctrl-I используйте Space b n
для следующего буфера и учитывайте, что Tab переключает буферы.
