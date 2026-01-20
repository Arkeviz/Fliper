#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent

; ============================================================
; Fliper - Конвертер раскладки ЙЦУКЕН ↔ QWERTY
; ============================================================

; Глобальные переменные
global AppName := "Fliper"
global AppVersion := "1.0.0"
global SettingsDir := A_AppData . "\Fliper"
global SettingsFile := SettingsDir . "\settings.ini"
global CurrentHotkey := "^Home"  ; Ctrl+Home по умолчанию
global CurrentLanguage := "en"   ; Язык интерфейса по умолчанию (English)
global SettingsGui := ""

; ============================================================
; ЛОКАЛИЗАЦИЯ
; ============================================================

; Словарь переводов
global Translations := Map()

; Русские переводы
Translations["ru"] := Map(
    "settings", "Настройки",
    "about", "О программе",
    "exit", "Выход",
    "hotkey_label", "Горячая клавиша:",
    "current_hotkey", "Текущий: ",
    "language_label", "Язык интерфейса:",
    "autorun_label", "Запускать вместе с Windows",
    "save_btn", "Сохранить",
    "cancel_btn", "Отмена",
    "close_btn", "Закрыть",
    "hotkey_error", "Пожалуйста, укажите горячую клавишу.",
    "hotkey_register_error", "Не удалось зарегистрировать горячую клавишу: ",
    "hotkey_used_error", "`n`nВозможно, она уже используется другим приложением.`n`n",
    "registry_error", "Ошибка записи в реестр:`n",
    "about_title", "О программе ",
    "about_desc", "Конвертер раскладки ЙЦУКЕН ↔ QWERTY",
    "about_hotkey", "Горячая клавиша: ",
    "about_usage", "Выделите текст и нажмите горячую клавишу для преобразования раскладки.",
    "about_releases", "Скачать новую версию",
    "about_help", "Справка",
    "about_feedback", "Обратная связь",
    "lang_ru", "Русский",
    "lang_en", "English"
)

; Английские переводы
Translations["en"] := Map(
    "settings", "Settings",
    "about", "About",
    "exit", "Exit",
    "hotkey_label", "Hotkey:",
    "current_hotkey", "Current: ",
    "language_label", "Interface language:",
    "autorun_label", "Start with Windows",
    "save_btn", "Save",
    "cancel_btn", "Cancel",
    "close_btn", "Close",
    "hotkey_error", "Please specify a hotkey.",
    "hotkey_register_error", "Failed to register hotkey: ",
    "hotkey_used_error", "`n`nIt may already be in use by another application.`n`n",
    "registry_error", "Registry write error:`n",
    "about_title", "About ",
    "about_desc", "Layout converter ЙЦУКЕН ↔ QWERTY",
    "about_hotkey", "Hotkey: ",
    "about_usage", "Select text and press the hotkey to convert the layout.",
    "about_releases", "Download new version",
    "about_help", "Help",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English"
)

; Функция получения перевода
GetText(key) {
    global Translations, CurrentLanguage
    
    if Translations.Has(CurrentLanguage) && Translations[CurrentLanguage].Has(key) {
        return Translations[CurrentLanguage][key]
    }
    ; Fallback на английский
    if Translations.Has("en") && Translations["en"].Has(key) {
        return Translations["en"][key]
    }
    return key
}

; ============================================================
; ТАБЛИЦЫ СИМВОЛОВ
; ============================================================

; Таблица RU → EN (кириллица в латиницу)
global RuToEn := Map(
    ; Основные буквы (нижний регистр)
    "й", "q", "ц", "w", "у", "e", "к", "r", "е", "t",
    "н", "y", "г", "u", "ш", "i", "щ", "o", "з", "p",
    "х", "[", "ъ", "]", "ф", "a", "ы", "s", "в", "d",
    "а", "f", "п", "g", "р", "h", "о", "j", "л", "k",
    "д", "l", "ж", ";", "э", "'", "я", "z", "ч", "x",
    "с", "c", "м", "v", "и", "b", "т", "n", "ь", "m",
    "б", ",", "ю", ".", "ё", "``",
    ; Основные буквы (верхний регистр)
    "Й", "Q", "Ц", "W", "У", "E", "К", "R", "Е", "T",
    "Н", "Y", "Г", "U", "Ш", "I", "Щ", "O", "З", "P",
    "Х", "{", "Ъ", "}", "Ф", "A", "Ы", "S", "В", "D",
    "А", "F", "П", "G", "Р", "H", "О", "J", "Л", "K",
    "Д", "L", "Ж", ":", "Э", "`"", "Я", "Z", "Ч", "X",
    "С", "C", "М", "V", "И", "B", "Т", "N", "Ь", "M",
    "Б", "<", "Ю", ">", "Ё", "~",
    ; Знаки препинания
    ".", "/", ",", "?", "`"", "@", "№", "#", ";", "$",
    ":", "^", "?", "&"
)

; Таблица EN → RU (латиница в кириллицу)
global EnToRu := Map(
    ; Основные буквы (нижний регистр)
    "q", "й", "w", "ц", "e", "у", "r", "к", "t", "е",
    "y", "н", "u", "г", "i", "ш", "o", "щ", "p", "з",
    "[", "х", "]", "ъ", "a", "ф", "s", "ы", "d", "в",
    "f", "а", "g", "п", "h", "р", "j", "о", "k", "л",
    "l", "д", ";", "ж", "'", "э", "z", "я", "x", "ч",
    "c", "с", "v", "м", "b", "и", "n", "т", "m", "ь",
    ",", "б", ".", "ю", "``", "ё",
    ; Основные буквы (верхний регистр)
    "Q", "Й", "W", "Ц", "E", "У", "R", "К", "T", "Е",
    "Y", "Н", "U", "Г", "I", "Ш", "O", "Щ", "P", "З",
    "{", "Х", "}", "Ъ", "A", "Ф", "S", "Ы", "D", "В",
    "F", "А", "G", "П", "H", "Р", "J", "О", "K", "Л",
    "L", "Д", ":", "Ж", "`"", "Э", "Z", "Я", "X", "Ч",
    "C", "С", "V", "М", "B", "И", "N", "Т", "M", "Ь",
    "<", "Б", ">", "Ю", "~", "Ё",
    ; Знаки препинания
    "/", ".", "?", ",", "@", "`"", "#", "№", "$", ";",
    "^", ":", "&", "?"
)

; ============================================================
; ИНИЦИАЛИЗАЦИЯ
; ============================================================

Init()

Init() {
    ; Создать директорию настроек если не существует
    if !DirExist(SettingsDir)
        DirCreate(SettingsDir)
    
    ; Загрузить настройки
    LoadSettings()
    
    ; Настроить трей
    SetupTray()
    
    ; Зарегистрировать хоткей
    RegisterHotkey(CurrentHotkey)
}

; ============================================================
; НАСТРОЙКИ (INI)
; ============================================================

LoadSettings() {
    global CurrentHotkey, CurrentLanguage
    
    if FileExist(SettingsFile) {
        CurrentHotkey := IniRead(SettingsFile, "Hotkey", "Key", "^Home")
        CurrentLanguage := IniRead(SettingsFile, "General", "Language", "en")
    } else {
        ; Создать файл настроек по умолчанию
        SaveSettings()
    }
}

SaveSettings() {
    global CurrentHotkey, CurrentLanguage
    
    IniWrite(CurrentHotkey, SettingsFile, "Hotkey", "Key")
    IniWrite(CurrentLanguage, SettingsFile, "General", "Language")
    IniWrite(IsAutorunEnabled() ? "1" : "0", SettingsFile, "Startup", "AutoRun")
}

; ============================================================
; АВТОЗАГРУЗКА (РЕЕСТР)
; ============================================================

IsAutorunEnabled() {
    try {
        regValue := RegRead("HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run", AppName)
        return regValue != ""
    } catch {
        return false
    }
}

SetAutorun(enable) {
    regPath := "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run"
    
    if enable {
        ; Получить путь к текущему скрипту или exe
        scriptPath := A_IsCompiled ? A_ScriptFullPath : "`"" . A_AhkPath . "`" `"" . A_ScriptFullPath . "`""
        try {
            RegWrite(scriptPath, "REG_SZ", regPath, AppName)
        } catch as e {
            MsgBox(GetText("registry_error") . e.Message, AppName, "Icon!")
        }
    } else {
        try {
            RegDelete(regPath, AppName)
        } catch {
            ; Запись может не существовать - это нормально
        }
    }
}

; ============================================================
; МЕНЮ ТРЕЯ
; ============================================================

SetupTray() {
    ; Установить иконку если существует
    if FileExist(A_ScriptDir . "\icon.ico")
        TraySetIcon(A_ScriptDir . "\icon.ico")
    
    ; Настроить всплывающую подсказку
    A_IconTip := AppName . " v" . AppVersion
    
    ; Удалить стандартные пункты
    A_TrayMenu.Delete()
    
    ; Добавить свои пункты
    A_TrayMenu.Add(GetText("settings"), ShowSettingsGui)
    A_TrayMenu.Add()  ; Разделитель
    A_TrayMenu.Add(GetText("about"), ShowAbout)
    A_TrayMenu.Add()  ; Разделитель
    A_TrayMenu.Add(GetText("exit"), ExitApp)
    
    ; Установить действие по умолчанию (двойной клик)
    A_TrayMenu.Default := GetText("settings")
}

ShowAbout(*) {
    global AboutGui
    
    ; Закрыть предыдущее окно если открыто
    if IsSet(AboutGui) && AboutGui {
        try AboutGui.Destroy()
    }
    
    AboutGui := Gui("+AlwaysOnTop", GetText("about_title") . AppName)
    AboutGui.SetFont("s10")
    
    ; Заголовок с названием и версией
    AboutGui.SetFont("s14 bold")
    AboutGui.Add("Text", "Center w300", AppName . " v" . AppVersion)
    
    ; Описание
    AboutGui.SetFont("s10 norm")
    AboutGui.Add("Text", "Center w300 y+10", GetText("about_desc"))
    
    ; Горячая клавиша
    AboutGui.Add("Text", "Center w300 y+15", GetText("about_hotkey") . FormatHotkey(CurrentHotkey))
    
    ; Инструкция
    AboutGui.Add("Text", "Center w300 y+10", GetText("about_usage"))
    
    ; Разделитель
    AboutGui.Add("Text", "w300 y+15 0x10")  ; SS_ETCHEDHORZ
    
    ; Ссылки
    AboutGui.Add("Link", "Center w300 y+10", '<a href="https://github.com/beatlejute/Fliper/releases">' . GetText("about_releases") . '</a>')
    AboutGui.Add("Link", "Center w300 y+5", '<a href="https://github.com/beatlejute/Fliper">' . GetText("about_help") . '</a>')
    AboutGui.Add("Link", "Center w300 y+5", '<a href="https://github.com/beatlejute/Fliper/issues">' . GetText("about_feedback") . '</a>')
    
    ; Кнопка закрытия
    AboutGui.Add("Button", "w100 y+20 Default", GetText("close_btn")).OnEvent("Click", CloseAboutGui)
    
    AboutGui.OnEvent("Close", CloseAboutGui)
    AboutGui.Show()
}

CloseAboutGui(*) {
    global AboutGui
    if IsSet(AboutGui) && AboutGui {
        try AboutGui.Destroy()
        AboutGui := ""
    }
}

ExitApp(*) {
    ExitApp()
}

; ============================================================
; GUI НАСТРОЕК
; ============================================================

ShowSettingsGui(*) {
    global SettingsGui, CurrentHotkey, CurrentLanguage
    
    ; Закрыть предыдущее окно если открыто
    if SettingsGui {
        try SettingsGui.Destroy()
    }
    
    SettingsGui := Gui("+AlwaysOnTop", AppName . " - " . GetText("settings"))
    SettingsGui.SetFont("s10")
    
    ; Горячая клавиша
    SettingsGui.Add("Text", , GetText("hotkey_label"))
    hotkeyCtrl := SettingsGui.Add("Hotkey", "vNewHotkey w200", CurrentHotkey)
    SettingsGui.Add("Text", "vCurrentHotkeyLabel", GetText("current_hotkey") . FormatHotkey(CurrentHotkey))
    
    ; Язык интерфейса
    SettingsGui.Add("Text", "y+15", GetText("language_label"))
    langDropdown := SettingsGui.Add("DropDownList", "vNewLanguage w200", [GetText("lang_ru"), GetText("lang_en")])
    ; Выбрать текущий язык
    langDropdown.Value := CurrentLanguage = "ru" ? 1 : 2
    
    ; Автозагрузка
    SettingsGui.Add("Text", "y+15", "")  ; Отступ
    autorunCheck := SettingsGui.Add("Checkbox", "vAutorunEnabled", GetText("autorun_label"))
    autorunCheck.Value := IsAutorunEnabled()
    
    ; Кнопки
    SettingsGui.Add("Text", "y+20", "")  ; Отступ
    SettingsGui.Add("Button", "w90 Default", GetText("save_btn")).OnEvent("Click", SaveSettingsGui)
    SettingsGui.Add("Button", "x+10 w90", GetText("cancel_btn")).OnEvent("Click", CloseSettingsGui)
    
    SettingsGui.OnEvent("Close", CloseSettingsGui)
    SettingsGui.Show()
}

SaveSettingsGui(*) {
    global SettingsGui, CurrentHotkey, CurrentLanguage
    
    ; Получить значения из GUI
    newHotkey := SettingsGui["NewHotkey"].Value
    newLanguageIndex := SettingsGui["NewLanguage"].Value
    autorunEnabled := SettingsGui["AutorunEnabled"].Value
    
    ; Преобразовать индекс языка в код
    newLanguage := newLanguageIndex = 1 ? "ru" : "en"
    
    ; Валидация хоткея
    if newHotkey = "" {
        MsgBox(GetText("hotkey_error"), AppName, "Icon!")
        return
    }
    
    ; Применить новый хоткей
    if newHotkey != CurrentHotkey {
        if !ChangeHotkey(newHotkey) {
            return  ; Ошибка уже показана в ChangeHotkey
        }
    }
    
    ; Применить настройку автозагрузки
    SetAutorun(autorunEnabled)
    
    ; Проверить изменение языка
    languageChanged := newLanguage != CurrentLanguage
    CurrentLanguage := newLanguage
    
    ; Сохранить в INI
    SaveSettings()
    
    ; Закрыть окно
    CloseSettingsGui()
    
    ; Обновить меню трея при смене языка
    if languageChanged {
        SetupTray()
    }
}

CloseSettingsGui(*) {
    global SettingsGui
    if SettingsGui {
        try SettingsGui.Destroy()
        SettingsGui := ""
    }
}

; ============================================================
; ФОРМАТИРОВАНИЕ ХОТКЕЯ
; ============================================================

; Форматирование хоткея для отображения
FormatHotkey(hk) {
    result := ""
    remaining := hk
    
    ; Обрабатываем модификаторы в начале строки
    Loop {
        if SubStr(remaining, 1, 1) = "^" {
            result .= "Ctrl+"
            remaining := SubStr(remaining, 2)
        } else if SubStr(remaining, 1, 1) = "!" {
            result .= "Alt+"
            remaining := SubStr(remaining, 2)
        } else if SubStr(remaining, 1, 1) = "+" {
            result .= "Shift+"
            remaining := SubStr(remaining, 2)
        } else if SubStr(remaining, 1, 1) = "#" {
            result .= "Win+"
            remaining := SubStr(remaining, 2)
        } else {
            break
        }
    }
    
    ; Добавляем оставшуюся часть (название клавиши)
    result .= remaining
    return result
}

; ============================================================
; УПРАВЛЕНИЕ ГОРЯЧИМИ КЛАВИШАМИ
; ============================================================

RegisterHotkey(hk) {
    try {
        Hotkey(hk, ConvertSelection, "On")
        return true
    } catch as e {
        MsgBox(GetText("hotkey_register_error") . FormatHotkey(hk) . "`n`n" . e.Message, AppName, "Icon!")
        return false
    }
}

UnregisterHotkey(hk) {
    try {
        Hotkey(hk, , "Off")
        return true
    } catch {
        return false
    }
}

ChangeHotkey(newHotkey) {
    global CurrentHotkey
    
    ; Попытаться зарегистрировать новый хоткей
    try {
        Hotkey(newHotkey, ConvertSelection, "On")
    } catch as e {
        MsgBox(GetText("hotkey_register_error") . FormatHotkey(newHotkey) . GetText("hotkey_used_error") . e.Message, AppName, "Icon!")
        return false
    }
    
    ; Отключить старый хоткей
    UnregisterHotkey(CurrentHotkey)
    
    ; Обновить текущий хоткей
    CurrentHotkey := newHotkey
    return true
}

; ============================================================
; РАБОТА С БУФЕРОМ ОБМЕНА
; ============================================================

; Основной обработчик горячей клавиши
ConvertSelection(*) {
    ; Сохранить текущее содержимое буфера
    savedClipboard := ClipboardAll()
    
    ; Очистить буфер
    A_Clipboard := ""
    
    ; Скопировать выделение
    Send("^c")
    
    ; Ждать появления данных в буфере (макс 500мс)
    if !ClipWait(0.5) {
        ; Нет выделения или таймаут - восстановить буфер и выйти
        A_Clipboard := savedClipboard
        return
    }
    
    ; Получить текст
    selectedText := A_Clipboard
    
    ; Проверить что есть текст
    if selectedText = "" {
        A_Clipboard := savedClipboard
        return
    }
    
    ; Определить направление и преобразовать
    direction := DetectDirection(selectedText)
    convertedText := ConvertText(selectedText, direction)
    
    ; Записать результат в буфер
    A_Clipboard := convertedText
    
    ; Вставить
    Send("^v")
    
    ; Подождать завершения вставки
    Sleep(100)
    
    ; Восстановить оригинальное содержимое буфера
    A_Clipboard := savedClipboard
}

; ============================================================
; ОПРЕДЕЛЕНИЕ НАПРАВЛЕНИЯ
; ============================================================

DetectDirection(text) {
    cyrillicCount := 0
    latinCount := 0
    
    Loop Parse, text {
        char := A_LoopField
        charCode := Ord(char)
        
        ; Кириллица: А-Я (1040-1071), а-я (1072-1103), Ё (1025), ё (1105)
        if (charCode >= 1040 && charCode <= 1103) || charCode = 1025 || charCode = 1105 {
            cyrillicCount++
        }
        ; Латиница: A-Z (65-90), a-z (97-122)
        else if (charCode >= 65 && charCode <= 90) || (charCode >= 97 && charCode <= 122) {
            latinCount++
        }
    }
    
    ; Если больше кириллицы - конвертируем в латиницу
    if cyrillicCount > latinCount {
        return "RU_TO_EN"
    }
    
    ; Иначе (включая равенство) - в кириллицу
    return "EN_TO_RU"
}

; ============================================================
; КОНВЕРТЕР ТЕКСТА
; ============================================================

ConvertText(text, direction) {
    global RuToEn, EnToRu
    
    ; Выбрать нужную таблицу
    charMap := direction = "RU_TO_EN" ? RuToEn : EnToRu
    
    result := ""
    
    Loop Parse, text {
        char := A_LoopField
        
        ; Проверить наличие в таблице
        if charMap.Has(char) {
            result .= charMap[char]
        } else {
            ; Символ не в таблице - оставить как есть
            result .= char
        }
    }
    
    return result
}