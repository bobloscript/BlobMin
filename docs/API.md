# BlobMin API

[Quick start](../README.md) · [Русская инструкция](../README.ru.md) · [Runnable demo](../Example.luau) · [Source](../Source.luau)

[Window](#window) · [Controls](#controls) · [Languages](#languages) · [Appearance](#appearance) · [Profiles](#profiles) · [Window actions](#window-actions)

## Window

Call `BlobMin.new(options)` once. Use `:` for methods on the returned window, its tabs and sections. A new window replaces the previous one.

| Option | Default | Behavior |
| --- | --- | --- |
| `Script`, `Title` | `"BlobMin"` | The header prefers `Script`. The search title prefers `Title`. Supply either to set both. |
| `Build` | Unset | Optional build label on the watermark. |
| `Theme` | `"BobloScript"` | Exact name from `BlobMin.ThemeOrder`. |
| `Size`, `MinSize` | `Vector2.new(586, 466)`, `Vector2.new(520, 380)` | Logical sizes before fitting to the screen. |
| `Resizable`, `IslandDraggable` | `true` | Disable resizing or island dragging independently. |
| `MenuKey` | `Enum.KeyCode.RightShift` | Toggles the panel and island. |
| `ConfigFolder` | `"BobloScript/BlobMin"` | Directory for profiles, language choice and island position. |
| `Loading` | `true` | Call `window:FinishLoading()` once construction is complete. Use `false` to skip the loader. |
| `Language` | Automatic | Initial language if no saved selection exists. |
| `AutoLanguage`, `LanguageButton` | `true` | Client locale detection and flag picker. |
| `Translations`, `OnLanguageChanged` | Unset | Per-language dictionaries and a callback receiving the new language code. |
| `NotifyPosition` | `"Top Left"` | Also accepts `"Top Right"`, `"Bottom Left"` and `"Bottom Right"`. |
| `NoLucideFetch` | `false` | Set to `true` to prevent downloading and executing the optional [Lucide provider](https://github.com/latte-soft/lucide-roblox). |
| `NoAssets` | `false` | Prefer built-in fonts and icons and disable Lucide fetching. |

`window:Category(name)` groups subsequent tabs. `window:Tab({ Name, Icon })` creates a tab. Add a section with `tab:Section({ Name, Side, Icon, Description, Collapsed })`. Only `Name` is needed. `Side` is 1 for left or 2 for right. Built-in icon names include `layout`, `gear`, `key`, `check`, `smile`, `file`, `user` and `cube`.

## Controls

The following block fits between creating `panel` and calling `FinishLoading()` in the quick start. Click the toggle or press **K** to update the label.

```lua
local status = panel:Label({ Name = "Preview off" })
local enabled = panel:Toggle({
    Name = "Live preview",
    Flag = "preview.enabled",
    Keybind = Enum.KeyCode.K,
    Callback = function(value)
        status:Set(value and "Preview on" or "Preview off")
    end,
})

local opacity = panel:Slider({
    Name = "Opacity", Min = 0, Max = 100, Default = 80, Suffix = "%",
})
panel:Button({
    Name = "Reset preview",
    Callback = function()
        enabled:Set(false)
        opacity:Set(80)
    end,
})
```

All methods below belong to a section. Pass one options table unless a different argument is shown.

| Method | Options and callback | Returned object |
| --- | --- | --- |
| `Toggle` | Boolean `Default`, optional `Keybind` and `KeybindMode` (`"Toggle"` or `"Hold"`). `Callback(boolean)`. Use `CountOnIsland = false` for utility toggles. | `.Value`, `:Set(value, silent)` |
| `Button` | `Primary`, `Keybind`, `Callback()` | `.Instance` |
| `Slider` | `Min`, `Max`, `Decimals`, `Suffix`, numeric `Default`. `Callback(value, suffix)` | `:Set(value, silent, animated)` |
| `RangeSlider` | Same options, with a two-number `Default`. `Callback(bounds, suffix)` receives a sorted pair. | `:Set({low, high}, silent, animated)` |
| `Dropdown` | `Options`, `Default`, `Multi`, `MaxRows`. `Callback(value)` | `.Value`, `:Set(value, silent)`, `:SetOptions(list)` |
| `Listbox` | `Options`, `Height`, `Empty`, `Callback(value)` | `:Set(value, silent)`, `:SetOptions(list)` |
| `Textbox` | `Placeholder`, `Default`, `Callback(text)` on focus loss | `.Instance.Text`, `:Set(text, silent)` |
| `InputButton` | `Placeholder`, `ButtonText`, `ButtonWidth`, `Callback(text)` on click | `.Instance.Text`, `:Set(text)` |
| `Keybind` | `Default` is an enum item. `Callback()` runs on press. | `.Key`, `:Set(key)` |
| `Colorpicker` | `Default` is a Color3. `Callback(color, alpha)` | `:Set(color, alpha, silent)` |
| `Label` | `Name` or `Text` | `:Set(text)` |
| `Paragraph` | `Title` and `Text` | `:Set({Title, Text})`, `:Remove()` |
| `Divider(text)` | Optional plain string | Visual separator |

A multi-select dropdown accepts an **array** when setting a value. Its callback and `.Value` provide a **map** keyed by option.

```lua
local layers = panel:Dropdown({
    Name = "Layers", Multi = true,
    Options = { "Labels", "Icons", "Hints" },
    Default = { "Labels" },
    Callback = function(selected)
        print("Icons visible", selected.Icons == true)
    end,
})
layers:Set({ "Labels", "Icons" }, true)
```

## Languages

The flag above search changes the language in place. Codes are `en`, `ru`, `pt`, `es`, `tr` and `id`. Regional codes such as `pt-BR` resolve to the supported base language.

The saved choice wins, followed by `Language`, client locale when enabled, then English. Use the exact original text as a translation key. The library translates its own interface. Supply translations for your script's labels. Keep the original strings in callbacks and profile keys.

```lua
local language = window:GetLanguage()
print(language, window:T("Settings"))
window:SetLanguage("pt-BR")
window:OpenLanguageMenu()
```

For formatted text, pass the format string and arguments to `window:T`. Recompute already formatted labels in `OnLanguageChanged`. See [Example.luau](../Example.luau) for a translated result counter.

## Appearance

```lua
window:ApplyTheme("BobloScript Light", true)
window:SetNotifyPlacement("Bottom Right", true)
window:Notify({
    Title = "Preview", Text = "Your panel is ready.",
    Type = "Success", Duration = 4,
})
```

- `BlobMin.ThemeOrder` lists all 33 theme names. `BlobMin.Themes[name]` contains its colors. `"BlobMin"` is a compatibility alias for `"BobloScript"`.
- `window:SetThemeColor(key, color)` changes one live color, for example `"Accent"`. `window:SetFont(name)`, `window:SetCasing(name)` and `window:SetTextWeight(name)` update typography.
- Notifications accept `Info`, `Success`, `Warning` or `Error`. A duration of zero keeps a notification until dismissed. `window:ClearNotifications()` clears the stack.

## Profiles

Create all controls before `window:BuildSettings(settingsTab)` so autoload can find their flags. Use a stable `Flag` per setting. Without one, keys depend on the original tab, section and control names. Use `NoSave = true` for temporary input.

- `window:SaveConfig(name)` writes a named profile. `window:ListConfigs()` returns the names. `window:LoadConfig(name)` returns false when the profile is missing. `window:DeleteConfig(name)` removes it.
- `window:ExportConfig()` returns current settings as a `BLOBMIN:` code. Pass a name to export a saved profile. `window:ImportConfig(code)` applies a code and returns a boolean.
- A profile code contains Base64-encoded JSON. Keep private text out of shared profiles. Use simple profile names without path separators.
- Without file operations, profiles can live in memory for the loaded module. Language and island position need file access to persist between sessions.

## Window actions

| Method | Result |
| --- | --- |
| `window:BuildSettings(tab)` | Adds profiles, autoload, menu controls, appearance and unload. |
| `window:BuildHome(tab, options)` | Adds player and game cards, changelog and server navigation actions. These can use network and teleport services. |
| `window:SelectTab(tab)` | Activates an existing tab. |
| `window:OpenSearch()` / `window:CloseSearch()` | Shows or hides the search panel. |
| `window:SetSidebarCollapsed(value, animated)` | Collapses or expands navigation. |
| `window:Minimize()` / `window:Restore()` | Moves between the panel and island. |
| `window:ResetIslandPosition()` | Returns the island to the top center. |
| `window:Toggle()` / `window:SetVisible(boolean)` | Toggles or sets visibility. |
| `window:IsAlive()` | Checks whether the window is mounted and still open. |
| `window:Close()` / `window:Destroy()` | Unloads with a fade or destroys immediately. The header × only minimizes. |

## Dynamic controls and pages

Call `section:SetVisible(false)` or `control:SetVisible(false)` to remove a section or row from layout and search. Passing `true` restores it. Hiding a control preserves its value and callback. `section:SetTitle(name)` and `control:SetTitle(name)` change the displayed caption and search entry while preserving the profile flag. Text inputs update their placeholder. Use `:Set(text)` for their contents.

```lua
local order = panel:SortableDropdown({
    Name = "Order", Options = {"First", "Second", "Third"}, MaxRows = 5,
    Callback = function(names) print(table.concat(names, ", ")) end,
})
order:Move(3, 1, true)
order:Toggle(true)
local chart = panel:Chart({Name = "Speed", Values = {10, 16, 13}, MaxPoints = 60})
chart:Push(19)
local page = window:CustomPage({Name = "Details"})
page:Section({Name = "History", Side = 2}):Label({Name = "Last minute"})
panel:Button({Name = "Details", Callback = function() page:Open() end})
```

- `SortableDropdown` takes an ordered array. Drag a row or use the arrows. `:Move(from, to, silent)` uses one-based indices. `:Set(array, silent)` replaces the order. `:SetOptions(array)` replaces it silently. `Format(value)` supplies display text, and `Open` sets the initial state.
- `Chart` draws a bar series with the range and latest value. `:Set(numbers)` replaces samples. `:Push(number)` appends a sample. `MaxPoints` is bounded to 2–200. Set `Min`, `Max`, `Height` and `Format(number)` as needed.
- `window:CustomPage({Name, BackText, Build, OnOpen, OnClose})` creates a private two-column page. Create a regular tab first. Add controls to `page.Back` or call `page:Section(options)`. `:Open()` remembers the current tab, `:Close()` returns to it. Build runs once, OnOpen runs on opening and OnClose runs on explicit close.
- `window:Overlay({Name, Width, Position})` returns a draggable HUD panel. Use `:Set(lines)` with a string array or `:Set({})` to hide it.
