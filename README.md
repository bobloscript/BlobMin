<p align="center"><img src="docs/bobloscript.svg" width="60" alt="BobloScript"></p>

# BlobMin

A Luau UI library for Roblox by [BobloScript](https://bobloscript.com). Build a searchable, two-column panel with touch controls, saved profiles, and a draggable island that brings the window back.

**[Русская инструкция](README.ru.md)** · [API reference](docs/API.md) · [Interactive example](Example.luau) · [Changes](CHANGELOG.md) · [llms.txt](llms.txt)

## Try the demo

The demo opens a working panel, runs eight checks, and shows their results. Choose a flag above the search box to switch languages. Press **K** to test a toggle or **J** to preview a notification.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/bobloscript/BlobMin/main/Example.luau"))()
```

These snippets require a client Luau environment with Roblox UI services, `game:HttpGet` and `loadstring`. They execute remote code. Review [the demo](Example.luau) and [the library](Source.luau) before running them. To keep a fixed copy, replace `main` in the source URL with a reviewed commit SHA. The demo has its own source URL.

## Load the library

```lua
local BlobMin = loadstring(game:HttpGet("https://raw.githubusercontent.com/bobloscript/BlobMin/main/Source.luau"))()
```

The loader returns a table. Create a window to display the UI. The example below includes the loader, so you can copy it as one block.

## Build your first panel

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

Click **Show message** to check the notification. Switch to Russian to see the same button change its text without recreating the window.

## Using the panel

| Action | How |
| --- | --- |
| Minimize | Press **Right Shift** or use **−** or **×** in the header. |
| Restore | Tap the island or press the menu key. Drag the island to move it. |
| Change language | Use the flag above search. Choose Русский, English, Português, Español, Türkçe, or Bahasa Indonesia. |
| Choose a theme | Open **Settings → Theming → Theme**. The three BobloScript palettes are first. |
| Show overlays | Turn on **Watermark** or **Hotkey List** in **Settings → Menu**. Both start off unless restored by a profile. |
| Unload | Choose **Settings → Menu → Unload interface**. In code, use `window:Close()`. |

BlobMin manages one window at a time. Calling `BlobMin.new` again replaces the previous window. Give each project a distinct `ConfigFolder`. See [profiles and persistence](docs/API.md#profiles) for details.

## Moving from lib_test

Replace the old URL with `https://raw.githubusercontent.com/bobloscript/BlobMin/main/Source.luau`. Keep your existing `ConfigFolder` and control flags to keep reading the same profiles.

**Origin** · BlobMin (Fork Mystrix Lib), maintained by BobloScript. Optional icons come from [Lucide Roblox](https://github.com/latte-soft/lucide-roblox). Both examples use built-in icons and disable the remote icon provider.
