<p align="center"><img src="docs/bobloscript.svg" width="60" alt="BobloScript"></p>

# BlobMin

Библиотека интерфейсов для Roblox на Luau от [BobloScript](https://bobloscript.com). В одном окне можно собрать вкладки, разместить элементы в двух колонках и добавить поиск, переводы и сохранение профилей.

**[English](README.md)** · [Справочник API](docs/API.md) · [Пример](Example.luau) · [Изменения](CHANGELOG.md) · [llms.txt](llms.txt)

## Запустить демо

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/bobloscript/BlobMin/main/Example.luau"))()
```

Откроется окно с восемью проверками. Нажмите **K**, чтобы проверить переключатель, или **J**, чтобы увидеть уведомление. На телефоне можно нажимать элементы в самом окне.

Для этих примеров нужна клиентская среда Luau с интерфейсом Roblox, `game:HttpGet` и `loadstring`. Загрузчик выполняет код из сети. Перед запуском просмотрите [пример](Example.luau) и [исходник](Source.luau). Чтобы зафиксировать версию, замените `main` в ссылке на исходник хешем проверенного коммита. В демо ссылка на библиотеку задана отдельно.

## Подключить библиотеку

```lua
local BlobMin = loadstring(game:HttpGet("https://raw.githubusercontent.com/bobloscript/BlobMin/main/Source.luau"))()
```

Загрузчик возвращает таблицу с методами. Чтобы увидеть окно, создайте его через `BlobMin.new`. Следующий пример уже содержит загрузчик, его можно скопировать целиком.

## Создать первое окно

```lua
local BlobMin = loadstring(game:HttpGet("https://raw.githubusercontent.com/bobloscript/BlobMin/main/Source.luau"))()

local window = BlobMin.new({
    Script = "My panel",
    ConfigFolder = "BobloScript/MyPanel",
    NoLucideFetch = true,
    Translations = {
        ru = { ["Preview"] = "Предпросмотр", ["Show message"] = "Показать сообщение",
               ["Hello!"] = "Привет!" },
    },
})

local tab = window:Tab({ Name = "Main", Icon = "layout" })
local panel = tab:Section({ Name = "Preview", Icon = "smile", Side = 1 })
panel:Button({
    Name = "Show message",
    Primary = true,
    Callback = function()
        window:Notify("Hello!", "Success")
    end,
})

window:BuildSettings(window:Tab({ Name = "Settings", Icon = "gear" }))
window:FinishLoading()
```

Выберите русский язык и нажмите **Показать сообщение**. Должно появиться уведомление «Привет!». Для перевода собственных элементов добавляйте исходные строки в `Translations`. Например, ключ `["Preview"]` совпадает с именем секции в коде.

## Управление

| Действие | Как выполнить |
| --- | --- |
| Сменить язык | Нажмите флаг над поиском. Доступны русский, английский, португальский, испанский, турецкий и индонезийский. |
| Свернуть | Нажмите **Right Shift**, **−** или **×**. Вместо окна появится островок. |
| Вернуться | Нажмите островок или клавишу меню. Островок можно перетаскивать. |
| Выбрать тему | Откройте **Настройки → Оформление → Тема**. В начале списка находятся BobloScript, BobloScript Light и BobloScript Winter. |
| Показать водяной знак и список клавиш | Включите их в **Настройки → Меню**. Оба выключены по умолчанию. Загруженный профиль может их включить. |
| Полностью закрыть | Выберите **Настройки → Меню → Отключить интерфейс** или вызовите `window:Close()`. |

## Сохранение настроек

Для каждого проекта укажите отдельную папку `ConfigFolder`. При наличии файлового доступа библиотека запоминает язык и положение островка. Сохранённый язык имеет приоритет над `Language` и языком клиента. При создании нового окна предыдущее закрывается.

Если раньше вы подключали `lib_test`, достаточно поменять адрес на `https://raw.githubusercontent.com/bobloscript/BlobMin/main/Source.luau`. Сохраните прежние `ConfigFolder` и `Flag`, чтобы использовать существующие профили.

**Об исходнике** · BlobMin (Fork Mystrix Lib) поддерживает BobloScript. В примерах используются встроенные значки. Для дополнительных иконок предусмотрена интеграция с [Lucide Roblox](https://github.com/latte-soft/lucide-roblox).

## Динамический интерфейс

У секции и её элементов есть методы `SetVisible(true/false)` и `SetTitle("Заголовок")`. Скрытые элементы освобождают место и исчезают из поиска. Имена флагов конфигурации сохраняются.

- `section:SortableDropdown({Name = "Порядок", Options = {"A", "B"}})` поддерживает перетаскивание и стрелки. В обработчик приходит массив в новом порядке.
- `section:Chart({Name = "Скорость", MaxPoints = 60})` строит график. Вызывайте `:Push(число)` или `:Set(массив)`.
- `win:CustomPage({Name = "Детали"})` создаёт внутреннюю страницу. Добавьте секции через `:Section(...)`, открывайте через `:Open()` и возвращайтесь через `:Close()`.
- `win:Overlay({Name = "Статус"})` создаёт перемещаемую панель. Передавайте строки через `:Set({"Строка"})`.

[Пример и все параметры](docs/API.md#dynamic-controls-and-pages)
