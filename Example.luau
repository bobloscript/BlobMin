-- BlobMin UI test • BobloScript
-- Source: https://github.com/bobloscript/BlobMin/blob/main/Source.luau
local URL = "https://raw.githubusercontent.com/bobloscript/BlobMin/main/Source.luau"

local function loadLibrary()
    assert(type(loadstring) == "function", "В этой среде недоступен loadstring")
    local source = game:HttpGet(URL)
    assert(type(source) == "string" and source:find("%S") and not source:match("^%s*<"),
        "Вместо Luau получен пустой ответ или HTML")
    local chunk, err = loadstring(source, "BlobMin")
    assert(chunk, err)
    local lib = chunk()
    assert(type(lib) == "table" and type(lib.new) == "function", "Source.luau не вернул библиотеку")
    return lib
end

local ok, BlobMin = pcall(loadLibrary)
if not ok then
    error("[BlobMin] Ошибка загрузки " .. URL .. " — " .. tostring(BlobMin), 0)
end

local win = BlobMin.new({
    Script = "UI Demo", Build = "Test", Theme = "BobloScript",
    AutoLanguage = true,
    Translations = {
        en = {
            ["Проверка"] = "Tests",
            ["Элементы"] = "Controls",
            ["Результаты"] = "Results",
            ["Проверяем элементы…"] = "Running checks…",
            ["Последнее действие"] = "Last action",
            ["Измените значение слева или нажмите K."] = "Change a value or press K.",
            ["Переключатель"] = "Toggle",
            ["Включён"] = "On",
            ["Выключен"] = "Off",
            ["Уровень"] = "Level",
            ["Диапазон"] = "Range",
            ["Режим"] = "Mode",
            ["Обычный"] = "Normal",
            ["Компактный"] = "Compact",
            ["Расширенный"] = "Extended",
            ["Текст"] = "Text",
            ["Иконка"] = "Icon",
            ["Подсказка"] = "Hint",
            ["Несколько вариантов"] = "Multiple selection",
            ["Выбрано"] = "Selected",
            ["Ничего"] = "Nothing",
            ["Введите текст и нажмите Enter"] = "Type and press Enter",
            ["Поле очищено"] = "Field cleared",
            ["Пройдено %d из %d"] = "Passed %d of %d",
            ["Ошибки"] = "Errors",
            [". Подробнее в консоли."] = ". See console for details.",
            ["Проверка завершена"] = "Checks complete",
            ["Измените значения слева. Здесь появится результат."] = "Change a control on the left to see the result here.",
            ["Проверить ещё раз"] = "Run again",
            ["Открыть поиск"] = "Open search",
            ["Управление"] = "Controls and shortcuts",
            ["Уведомления"] = "Notifications",
            ["Сообщение"] = "Message",
            ["Просмотр"] = "Preview",
            ["Привет от BobloScript!"] = "Hello from BobloScript!",
            ["Тип"] = "Type",
            ["Длительность"] = "Duration",
            ["Свой цвет"] = "Custom color",
            ["Цвет"] = "Color",
            ["Показать"] = "Show",
            ["Очистить"] = "Clear",
            ["Проверка цвета"] = "Color preview",
            ["Включите «Свой цвет», выберите оттенок и нажмите «Показать»."] = "Enable custom color, pick a shade and press Show.",
            ["Настройки"] = "Settings",
            ["Свернуть в островок"] = "Minimize to island",
            ["Для смены языка нажмите флаг над поиском. Right Shift или × сворачивают окно. Нажмите островок, чтобы вернуться."] = "Tap the flag above search to switch languages. Right Shift or × minimizes the window. Tap the island to return.",
        },
        pt = {
            ["Проверка"] = "Testes",
            ["Элементы"] = "Controles",
            ["Результаты"] = "Resultados",
            ["Проверяем элементы…"] = "Executando testes…",
            ["Последнее действие"] = "Última ação",
            ["Измените значение слева или нажмите K."] = "Altere um valor ou pressione K.",
            ["Переключатель"] = "Interruptor",
            ["Включён"] = "Ligado",
            ["Выключен"] = "Desligado",
            ["Уровень"] = "Nível",
            ["Диапазон"] = "Intervalo",
            ["Режим"] = "Modo",
            ["Обычный"] = "Normal",
            ["Компактный"] = "Compacto",
            ["Расширенный"] = "Expandido",
            ["Текст"] = "Texto",
            ["Иконка"] = "Ícone",
            ["Подсказка"] = "Dica",
            ["Несколько вариантов"] = "Seleção múltipla",
            ["Выбрано"] = "Selecionado",
            ["Ничего"] = "Nada",
            ["Введите текст и нажмите Enter"] = "Digite e pressione Enter",
            ["Поле очищено"] = "Campo limpo",
            ["Пройдено %d из %d"] = "Passaram %d de %d",
            ["Ошибки"] = "Erros",
            [". Подробнее в консоли."] = ". Veja o console.",
            ["Проверка завершена"] = "Testes concluídos",
            ["Измените значения слева. Здесь появится результат."] = "Use um controle à esquerda para ver o resultado aqui.",
            ["Проверить ещё раз"] = "Testar novamente",
            ["Открыть поиск"] = "Abrir pesquisa",
            ["Управление"] = "Controles e atalhos",
            ["Уведомления"] = "Notificações",
            ["Сообщение"] = "Mensagem",
            ["Просмотр"] = "Prévia",
            ["Привет от BobloScript!"] = "Olá do BobloScript!",
            ["Тип"] = "Tipo",
            ["Длительность"] = "Duração",
            ["Свой цвет"] = "Cor personalizada",
            ["Цвет"] = "Cor",
            ["Показать"] = "Mostrar",
            ["Очистить"] = "Limpar",
            ["Проверка цвета"] = "Prévia da cor",
            ["Включите «Свой цвет», выберите оттенок и нажмите «Показать»."] = "Ative “Cor personalizada”, escolha uma cor e toque em “Mostrar”.",
            ["Настройки"] = "Configurações",
            ["Свернуть в островок"] = "Minimizar para a ilha",
            ["Для смены языка нажмите флаг над поиском. Right Shift или × сворачивают окно. Нажмите островок, чтобы вернуться."] = "Toque na bandeira acima da pesquisa para mudar o idioma. Right Shift ou × minimiza a janela. Toque na ilha para voltar.",
        },
        es = {
            ["Проверка"] = "Pruebas",
            ["Элементы"] = "Controles",
            ["Результаты"] = "Resultados",
            ["Проверяем элементы…"] = "Ejecutando pruebas…",
            ["Последнее действие"] = "Última acción",
            ["Измените значение слева или нажмите K."] = "Cambia un valor o pulsa K.",
            ["Переключатель"] = "Interruptor",
            ["Включён"] = "Activado",
            ["Выключен"] = "Desactivado",
            ["Уровень"] = "Nivel",
            ["Диапазон"] = "Intervalo",
            ["Режим"] = "Modo",
            ["Обычный"] = "Normal",
            ["Компактный"] = "Compacto",
            ["Расширенный"] = "Ampliado",
            ["Текст"] = "Texto",
            ["Иконка"] = "Icono",
            ["Подсказка"] = "Sugerencia",
            ["Несколько вариантов"] = "Selección múltiple",
            ["Выбрано"] = "Selección",
            ["Ничего"] = "Nada",
            ["Введите текст и нажмите Enter"] = "Escribe y pulsa Enter",
            ["Поле очищено"] = "Campo vacío",
            ["Пройдено %d из %d"] = "Superadas %d de %d",
            ["Ошибки"] = "Errores",
            [". Подробнее в консоли."] = ". Consulta la consola.",
            ["Проверка завершена"] = "Pruebas terminadas",
            ["Измените значения слева. Здесь появится результат."] = "Cambia un control de la izquierda para ver el resultado aquí.",
            ["Проверить ещё раз"] = "Volver a probar",
            ["Открыть поиск"] = "Abrir búsqueda",
            ["Управление"] = "Controles y atajos",
            ["Уведомления"] = "Notificaciones",
            ["Сообщение"] = "Mensaje",
            ["Просмотр"] = "Vista previa",
            ["Привет от BobloScript!"] = "¡Hola desde BobloScript!",
            ["Тип"] = "Tipo",
            ["Длительность"] = "Duración",
            ["Свой цвет"] = "Color personalizado",
            ["Цвет"] = "Color",
            ["Показать"] = "Mostrar",
            ["Очистить"] = "Limpiar",
            ["Проверка цвета"] = "Vista previa del color",
            ["Включите «Свой цвет», выберите оттенок и нажмите «Показать»."] = "Activa «Color personalizado», elige un tono y pulsa «Mostrar».",
            ["Настройки"] = "Ajustes",
            ["Свернуть в островок"] = "Minimizar a la isla",
            ["Для смены языка нажмите флаг над поиском. Right Shift или × сворачивают окно. Нажмите островок, чтобы вернуться."] = "Pulsa la bandera sobre el buscador para cambiar de idioma. Right Shift o × minimizan la ventana. Toca la isla para volver.",
        },
        tr = {
            ["Проверка"] = "Testler",
            ["Элементы"] = "Kontroller",
            ["Результаты"] = "Sonuçlar",
            ["Проверяем элементы…"] = "Testler çalışıyor…",
            ["Последнее действие"] = "Son işlem",
            ["Измените значение слева или нажмите K."] = "Bir değeri değiştir veya K tuşuna bas.",
            ["Переключатель"] = "Anahtar",
            ["Включён"] = "Açık",
            ["Выключен"] = "Kapalı",
            ["Уровень"] = "Seviye",
            ["Диапазон"] = "Aralık",
            ["Режим"] = "Mod",
            ["Обычный"] = "Normal",
            ["Компактный"] = "Kompakt",
            ["Расширенный"] = "Geniş",
            ["Текст"] = "Metin",
            ["Иконка"] = "Simge",
            ["Подсказка"] = "İpucu",
            ["Несколько вариантов"] = "Çoklu seçim",
            ["Выбрано"] = "Seçilenler",
            ["Ничего"] = "Hiçbiri",
            ["Введите текст и нажмите Enter"] = "Yaz ve Enter’a bas",
            ["Поле очищено"] = "Alan temizlendi",
            ["Пройдено %d из %d"] = "Başarılı testler %d / %d",
            ["Ошибки"] = "Hatalar",
            [". Подробнее в консоли."] = ". Ayrıntılar konsolda.",
            ["Проверка завершена"] = "Testler tamamlandı",
            ["Измените значения слева. Здесь появится результат."] = "Sonucu burada görmek için soldaki bir ayarı değiştir.",
            ["Проверить ещё раз"] = "Yeniden dene",
            ["Открыть поиск"] = "Aramayı aç",
            ["Управление"] = "Kontroller ve kısayollar",
            ["Уведомления"] = "Bildirimler",
            ["Сообщение"] = "Mesaj",
            ["Просмотр"] = "Ön izleme",
            ["Привет от BobloScript!"] = "BobloScript’ten merhaba!",
            ["Тип"] = "Tür",
            ["Длительность"] = "Süre",
            ["Свой цвет"] = "Özel renk",
            ["Цвет"] = "Renk",
            ["Показать"] = "Göster",
            ["Очистить"] = "Temizle",
            ["Проверка цвета"] = "Renk ön izlemesi",
            ["Включите «Свой цвет», выберите оттенок и нажмите «Показать»."] = "Özel rengi aç, bir renk seç ve Göster’e bas.",
            ["Настройки"] = "Ayarlar",
            ["Свернуть в островок"] = "Adaya küçült",
            ["Для смены языка нажмите флаг над поиском. Right Shift или × сворачивают окно. Нажмите островок, чтобы вернуться."] = "Dili değiştirmek için arama alanının üstündeki bayrağa dokun. Sağ Shift veya × ile küçült. Geri dönmek için adaya dokun.",
        },
        id = {
            ["Проверка"] = "Pengujian",
            ["Элементы"] = "Kontrol",
            ["Результаты"] = "Hasil",
            ["Проверяем элементы…"] = "Menjalankan tes…",
            ["Последнее действие"] = "Tindakan terakhir",
            ["Измените значение слева или нажмите K."] = "Ubah nilai atau tekan K.",
            ["Переключатель"] = "Sakelar",
            ["Включён"] = "Aktif",
            ["Выключен"] = "Nonaktif",
            ["Уровень"] = "Level",
            ["Диапазон"] = "Rentang",
            ["Режим"] = "Mode",
            ["Обычный"] = "Normal",
            ["Компактный"] = "Ringkas",
            ["Расширенный"] = "Lengkap",
            ["Текст"] = "Teks",
            ["Иконка"] = "Ikon",
            ["Подсказка"] = "Petunjuk",
            ["Несколько вариантов"] = "Pilihan ganda",
            ["Выбрано"] = "Dipilih",
            ["Ничего"] = "Tidak ada",
            ["Введите текст и нажмите Enter"] = "Ketik dan tekan Enter",
            ["Поле очищено"] = "Kolom dikosongkan",
            ["Пройдено %d из %d"] = "Lulus %d dari %d",
            ["Ошибки"] = "Kesalahan",
            [". Подробнее в консоли."] = ". Lihat konsol.",
            ["Проверка завершена"] = "Tes selesai",
            ["Измените значения слева. Здесь появится результат."] = "Ubah kontrol di kiri untuk melihat hasil di sini.",
            ["Проверить ещё раз"] = "Uji lagi",
            ["Открыть поиск"] = "Buka pencarian",
            ["Управление"] = "Kontrol dan pintasan",
            ["Уведомления"] = "Notifikasi",
            ["Сообщение"] = "Pesan",
            ["Просмотр"] = "Pratinjau",
            ["Привет от BobloScript!"] = "Salam dari BobloScript!",
            ["Тип"] = "Jenis",
            ["Длительность"] = "Durasi",
            ["Свой цвет"] = "Warna khusus",
            ["Цвет"] = "Warna",
            ["Показать"] = "Tampilkan",
            ["Очистить"] = "Bersihkan",
            ["Проверка цвета"] = "Pratinjau warna",
            ["Включите «Свой цвет», выберите оттенок и нажмите «Показать»."] = "Aktifkan Warna khusus, pilih warna lalu ketuk Tampilkan.",
            ["Настройки"] = "Pengaturan",
            ["Свернуть в островок"] = "Perkecil ke pulau",
            ["Для смены языка нажмите флаг над поиском. Right Shift или × сворачивают окно. Нажмите островок, чтобы вернуться."] = "Ketuk bendera di atas pencarian untuk mengganti bahasa. Tekan Shift kanan atau × untuk memperkecil. Ketuk pulau untuk kembali.",
        },
    },
    ConfigFolder = "BobloScript/BlobMin/Test",
    MenuKey = Enum.KeyCode.RightShift,
    NoLucideFetch = true, -- Только встроенные иконки, без загрузки второго скрипта.
})

local function build()
    local function tr(s, ...)
        if win.T then return win:T(s, ...) end
        return string.format(s, ...)
    end
    win:Category("BlobMin")
    local main = win:Tab({ Name = "Проверка", Icon = "check" })
    local inputs = main:Section({ Name = "Элементы", Icon = "layout", Side = 1 })
    local report = main:Section({ Name = "Результаты", Icon = "target", Side = 2 })
    local summary = report:Label({ Name = "Проверяем элементы…" })
    local last = report:Paragraph({
        Title = "Последнее действие",
        Text = "Измените значение слева или нажмите K.",
    })
    local lastName, lastValue
    local function show(name, value)
        lastName, lastValue = name, value
        last:Set({ Title = name, Text = type(value) == "function" and value() or tostring(value) })
    end

    local toggle = inputs:Toggle({
        Name = "Переключатель", Keybind = Enum.KeyCode.K, Default = false,
        Callback = function(v) show("Переключатель", v and "Включён" or "Выключен") end,
    })
    local slider = inputs:Slider({
        Name = "Уровень", Min = 0, Max = 100, Default = 45, Suffix = "%",
        Callback = function(v) show("Уровень", v .. "%") end,
    })
    local range = inputs:RangeSlider({
        Name = "Диапазон", Min = 0, Max = 100, Default = { 20, 80 },
        Callback = function(v) show("Диапазон", v[1] .. " – " .. v[2]) end,
    })
    local mode = inputs:Dropdown({
        Name = "Режим", Options = { "Обычный", "Компактный", "Расширенный" }, Default = "Обычный",
        Callback = function(v) show("Режим", v) end,
    })
    local tags = { "Текст", "Иконка", "Подсказка" }
    local function selected(values)
        local list = {}
        for _, tag in ipairs(tags) do
            if values[tag] then table.insert(list, tag) end
        end
        return list
    end
    local multi = inputs:Dropdown({
        Name = "Несколько вариантов", Multi = true, Options = tags, Default = { tags[1] },
        Callback = function(values)
            local list = selected(values)
            show("Выбрано", function()
                local names = {}
                for i, name in ipairs(list) do names[i] = tr(name) end
                return #names > 0 and table.concat(names, ", ") or "Ничего"
            end)
        end,
    })
    local field = inputs:Textbox({
        Name = "Текст", Placeholder = "Введите текст и нажмите Enter", NoSave = true,
        Callback = function(v) show("Текст", v ~= "" and v or "Поле очищено") end,
    })

    -- Проверяем API элементов без вызова пользовательских обработчиков.
    local score, totalChecks
    local function updateSummary()
        if score then summary:Set(tr("Пройдено %d из %d", score, totalChecks)) end
    end
    win.OnLanguageChanged = function()
        updateSummary()
        if lastName then show(lastName, lastValue) end
    end
    local function runChecks()
        local total, passed, failed = 0, 0, {}
        local function check(name, test)
            total += 1
            local success, err = pcall(test)
            if success then
                passed += 1
            else
                table.insert(failed, name)
                warn("[BlobMin] " .. name .. " — " .. tostring(err))
            end
        end
        local function probe(name, control, sample, verify)
            check(name, function()
                local original = control == multi and selected(control.Value) or control.Value
                local success, valid = pcall(function()
                    control:Set(sample, true, false)
                    return verify(control.Value)
                end)
                control:Set(original, true, false)
                assert(success, tostring(valid))
                assert(valid, "Неожиданное значение")
            end)
        end
        local target = not toggle.Value
        probe("Toggle", toggle, target, function(v) return v == target end)
        probe("Slider", slider, 130, function(v) return v == 100 end)
        probe("RangeSlider", range, { 86, 12 }, function(v) return v[1] == 12 and v[2] == 86 end)
        probe("Dropdown", mode, "Компактный", function(v) return v == "Компактный" end)
        probe("Multi", multi, { tags[2], tags[3] }, function(v)
            return v[tags[2]] and v[tags[3]] and not v[tags[1]]
        end)
        probe("Textbox", field, "Привет!", function(v) return v == "Привет!" and field.Instance.Text == v end)
        check("ExportConfig", function()
            local code = win:ExportConfig()
            assert(type(code) == "string" and code:match("^BLOBMIN:.+"), "Пустой или неверный код")
        end)
        check("Languages", function()
            for _, code in ipairs({ "ru", "en", "pt", "es", "tr", "id" }) do
                assert(BlobMin.Languages and BlobMin.Languages[code], "Language missing: " .. code)
            end
            assert(win.LanguageFlags[win:GetLanguage()].Visible, "Flag mismatch")
        end)
        score, totalChecks = passed, total
        local result = tr("Пройдено %d из %d", passed, total)
        summary:Set(result)
        print("[BlobMin] " .. result)
        if #failed > 0 then
            show("Ошибки", function() return table.concat(failed, ", ") .. tr(". Подробнее в консоли.") end)
        else
            show("Проверка завершена", "Измените значения слева. Здесь появится результат.")
        end
    end

    report:Button({ Name = "Проверить ещё раз", Primary = true, Callback = runChecks })
    report:Button({ Name = "Открыть поиск", Callback = function() win:OpenSearch() end })
    report:Button({ Name = "Свернуть в островок", Callback = function() win:Minimize() end })
    report:Paragraph({
        Title = "Управление",
        Text = "Для смены языка нажмите флаг над поиском. Right Shift или × сворачивают окно. Нажмите островок, чтобы вернуться.",
    })

    local alerts = win:Tab({ Name = "Уведомления", Icon = "smile" })
    local builder = alerts:Section({ Name = "Сообщение", Icon = "file", Side = 1 })
    local actions = alerts:Section({ Name = "Просмотр", Icon = "layout", Side = 2 })
    local text = builder:Textbox({ Name = "Сообщение", Placeholder = "Привет от BobloScript!", NoSave = true })
    local kind = builder:Dropdown({
        Name = "Тип", Options = { "Info", "Success", "Warning", "Error" }, Default = "Success",
    })
    local duration = builder:Slider({ Name = "Длительность", Min = 1, Max = 10, Default = 4, Suffix = "s" })
    local custom = builder:Toggle({ Name = "Свой цвет", Default = false })
    local tint = builder:Colorpicker({ Name = "Цвет", Default = (BlobMin.Themes.BobloScript or BlobMin.Themes.BlobMin).Accent })
    local function preview()
        local message = text.Instance.Text
        win:Notify({
            Title = "BlobMin • " .. tr(kind.Value), Text = message ~= "" and message or "Привет от BobloScript!",
            Type = kind.Value, Duration = duration.Value, Color = custom.Value and tint.Value or nil,
        })
    end
    actions:Button({ Name = "Показать", Primary = true, Callback = preview })
    actions:Keybind({ Name = "Показать", Default = Enum.KeyCode.J, Callback = preview })
    actions:Button({ Name = "Очистить", Callback = function() win:ClearNotifications() end })
    actions:Paragraph({ Title = "Проверка цвета", Text = "Включите «Свой цвет», выберите оттенок и нажмите «Показать»." })

    if win.CustomPage then
        local demo = win:Tab({ Name = "Динамика", Icon = "layout" })
        local tools = demo:Section({ Name = "Очередь", Side = 1 })
        local series = demo:Section({ Name = "График", Side = 2 })
        local chart = series:Chart({ Name = "Значения", Values = {2, 4, 3, 7, 6}, MaxPoints = 24 })
        local page = win:CustomPage({ Name = "Подробности", BackText = "Назад" })
        local details = page.Back:Label({ Name = "A → B → C" })
        tools:SortableDropdown({
            Name = "Порядок", Options = {"A", "B", "C"}, Open = true, NoSave = true,
            Callback = function(values) details:SetTitle(table.concat(values, " → ")) end,
        })
        tools:Button({ Name = "Подробности", Callback = function() page:Open() end })
        tools:Toggle({ Name = "Показывать график", Default = true, NoSave = true,
            Callback = function(value) series:SetVisible(value) end })
        series:Slider({ Name = "Добавить точку", Min = 0, Max = 10, NoSave = true,
            Callback = function(value) chart:Push(value) end })
    end
    win:BuildSettings(win:Tab({ Name = "Настройки", Icon = "gear" }))
    runChecks()
    win:FinishLoading()
end

local built, reason = pcall(build)
if not built then
    pcall(function() win:Destroy() end)
    error("[BlobMin] Ошибка создания интерфейса — " .. tostring(reason), 0)
end
return win
