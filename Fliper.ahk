#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent

; ============================================================
; Fliper - Универсальный конвертер раскладок клавиатуры
; ============================================================

; Глобальные переменные
global AppName := "Fliper"
global AppVersion := "1.1.0"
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
    "about_desc", "Универсальный конвертер раскладок клавиатуры",
    "about_hotkey", "Горячая клавиша: ",
    "about_usage", "Выделите текст и нажмите горячую клавишу для преобразования раскладки.",
    "about_layouts", "Обнаруженные раскладки:",
    "about_no_layouts", "Поддерживаемые раскладки не обнаружены",
    "no_layouts_warning", "Не обнаружено поддерживаемых раскладок клавиатуры.`n`nПрограмма будет работать в ограниченном режиме с базовой конвертацией EN↔RU.",
    "about_releases", "Скачать новую версию",
    "about_help", "Справка",
    "about_feedback", "Обратная связь",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Латиница",
    "category_cyrillic", "Кириллица",
    "category_greek", "Греческий",
    "category_arabic", "Арабский",
    "category_hebrew", "Иврит",
    "category_georgian", "Грузинский",
    "about_supported_langs", "Поддерживается 40+ языков"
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
    "about_desc", "Universal keyboard layout converter",
    "about_hotkey", "Hotkey: ",
    "about_usage", "Select text and press the hotkey to convert the layout.",
    "about_layouts", "Detected layouts:",
    "about_no_layouts", "No supported layouts detected",
    "no_layouts_warning", "No supported keyboard layouts detected.`n`nThe program will work in limited mode with basic EN↔RU conversion.",
    "about_releases", "Download new version",
    "about_help", "Help",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "O'zbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latin",
    "category_cyrillic", "Cyrillic",
    "category_greek", "Greek",
    "category_arabic", "Arabic",
    "category_hebrew", "Hebrew",
    "category_georgian", "Georgian",
    "about_supported_langs", "30+ languages supported"
)

; Немецкие переводы
Translations["de"] := Map(
    "settings", "Einstellungen",
    "about", "Über",
    "exit", "Beenden",
    "hotkey_label", "Tastenkombination:",
    "current_hotkey", "Aktuell: ",
    "language_label", "Oberflächensprache:",
    "autorun_label", "Mit Windows starten",
    "save_btn", "Speichern",
    "cancel_btn", "Abbrechen",
    "close_btn", "Schließen",
    "hotkey_error", "Bitte geben Sie eine Tastenkombination an.",
    "hotkey_register_error", "Tastenkombination konnte nicht registriert werden: ",
    "hotkey_used_error", "`n`nSie wird möglicherweise bereits von einer anderen Anwendung verwendet.`n`n",
    "registry_error", "Fehler beim Schreiben in die Registry:`n",
    "about_title", "Über ",
    "about_desc", "Universeller Tastaturlayout-Konverter",
    "about_hotkey", "Tastenkombination: ",
    "about_usage", "Wählen Sie Text aus und drücken Sie die Tastenkombination, um das Layout zu konvertieren.",
    "about_layouts", "Erkannte Layouts:",
    "about_no_layouts", "Keine unterstützten Layouts erkannt",
    "no_layouts_warning", "Keine unterstützten Tastaturlayouts erkannt.`n`nDas Programm arbeitet im eingeschränkten Modus mit einfacher EN↔RU-Konvertierung.",
    "about_releases", "Neue Version herunterladen",
    "about_help", "Hilfe",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "O'zbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Lateinisch",
    "category_cyrillic", "Kyrillisch",
    "category_greek", "Griechisch",
    "category_arabic", "Arabisch",
    "category_hebrew", "Hebräisch",
    "category_georgian", "Georgisch",
    "about_supported_langs", "40+ Sprachen unterstützt"
)

; Французские переводы
Translations["fr"] := Map(
    "settings", "Paramètres",
    "about", "À propos",
    "exit", "Quitter",
    "hotkey_label", "Raccourci clavier:",
    "current_hotkey", "Actuel: ",
    "language_label", "Langue de l'interface:",
    "autorun_label", "Démarrer avec Windows",
    "save_btn", "Enregistrer",
    "cancel_btn", "Annuler",
    "close_btn", "Fermer",
    "hotkey_error", "Veuillez spécifier un raccourci clavier.",
    "hotkey_register_error", "Impossible d'enregistrer le raccourci: ",
    "hotkey_used_error", "`n`nIl est peut-être déjà utilisé par une autre application.`n`n",
    "registry_error", "Erreur d'écriture dans le registre:`n",
    "about_title", "À propos de ",
    "about_desc", "Convertisseur universel de disposition clavier",
    "about_hotkey", "Raccourci: ",
    "about_usage", "Sélectionnez le texte et appuyez sur le raccourci pour convertir la disposition.",
    "about_layouts", "Dispositions détectées:",
    "about_no_layouts", "Aucune disposition supportée détectée",
    "no_layouts_warning", "Aucune disposition clavier supportée détectée.`n`nLe programme fonctionnera en mode limité avec conversion EN↔RU de base.",
    "about_releases", "Télécharger nouvelle version",
    "about_help", "Aide",
    "about_feedback", "Commentaires",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latin",
    "category_cyrillic", "Cyrillique",
    "category_greek", "Grec",
    "category_arabic", "Arabe",
    "category_hebrew", "Hébreu",
    "category_georgian", "Géorgien",
    "about_supported_langs", "40+ langues supportées"
)

; Испанские переводы
Translations["es"] := Map(
    "settings", "Configuración",
    "about", "Acerca de",
    "exit", "Salir",
    "hotkey_label", "Tecla de acceso rápido:",
    "current_hotkey", "Actual: ",
    "language_label", "Idioma de la interfaz:",
    "autorun_label", "Iniciar con Windows",
    "save_btn", "Guardar",
    "cancel_btn", "Cancelar",
    "close_btn", "Cerrar",
    "hotkey_error", "Por favor, especifique una tecla de acceso rápido.",
    "hotkey_register_error", "No se pudo registrar la tecla: ",
    "hotkey_used_error", "`n`nPuede que ya esté en uso por otra aplicación.`n`n",
    "registry_error", "Error al escribir en el registro:`n",
    "about_title", "Acerca de ",
    "about_desc", "Convertidor universal de diseño de teclado",
    "about_hotkey", "Tecla de acceso: ",
    "about_usage", "Seleccione el texto y presione la tecla para convertir el diseño.",
    "about_layouts", "Diseños detectados:",
    "about_no_layouts", "No se detectaron diseños compatibles",
    "no_layouts_warning", "No se detectaron diseños de teclado compatibles.`n`nEl programa funcionará en modo limitado con conversión básica EN↔RU.",
    "about_releases", "Descargar nueva versión",
    "about_help", "Ayuda",
    "about_feedback", "Comentarios",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latino",
    "category_cyrillic", "Cirílico",
    "category_greek", "Griego",
    "category_arabic", "Árabe",
    "category_hebrew", "Hebreo",
    "category_georgian", "Georgiano",
    "about_supported_langs", "40+ idiomas soportados"
)

; Португальские переводы
Translations["pt"] := Map(
    "settings", "Configurações",
    "about", "Sobre",
    "exit", "Sair",
    "hotkey_label", "Tecla de atalho:",
    "current_hotkey", "Atual: ",
    "language_label", "Idioma da interface:",
    "autorun_label", "Iniciar com o Windows",
    "save_btn", "Salvar",
    "cancel_btn", "Cancelar",
    "close_btn", "Fechar",
    "hotkey_error", "Por favor, especifique uma tecla de atalho.",
    "hotkey_register_error", "Falha ao registrar tecla de atalho: ",
    "hotkey_used_error", "`n`nPode já estar em uso por outro aplicativo.`n`n",
    "registry_error", "Erro ao escrever no registro:`n",
    "about_title", "Sobre ",
    "about_desc", "Conversor universal de layout de teclado",
    "about_hotkey", "Tecla de atalho: ",
    "about_usage", "Selecione o texto e pressione a tecla de atalho para converter o layout.",
    "about_layouts", "Layouts detectados:",
    "about_no_layouts", "Nenhum layout suportado detectado",
    "no_layouts_warning", "Nenhum layout de teclado suportado detectado.`n`nO programa funcionará em modo limitado com conversão básica EN↔RU.",
    "about_releases", "Baixar nova versão",
    "about_help", "Ajuda",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latino",
    "category_cyrillic", "Cirílico",
    "category_greek", "Grego",
    "category_arabic", "Árabe",
    "category_hebrew", "Hebraico",
    "category_georgian", "Georgiano",
    "about_supported_langs", "40+ idiomas suportados"
)

; Итальянские переводы
Translations["it"] := Map(
    "settings", "Impostazioni",
    "about", "Informazioni",
    "exit", "Esci",
    "hotkey_label", "Tasto di scelta rapida:",
    "current_hotkey", "Attuale: ",
    "language_label", "Lingua dell'interfaccia:",
    "autorun_label", "Avvia con Windows",
    "save_btn", "Salva",
    "cancel_btn", "Annulla",
    "close_btn", "Chiudi",
    "hotkey_error", "Per favore specifica un tasto rapido.",
    "hotkey_register_error", "Impossibile registrare il tasto: ",
    "hotkey_used_error", "`n`nPotrebbe essere già in uso da un'altra applicazione.`n`n",
    "registry_error", "Errore di scrittura nel registro:`n",
    "about_title", "Informazioni su ",
    "about_desc", "Convertitore universale di layout tastiera",
    "about_hotkey", "Tasto rapido: ",
    "about_usage", "Seleziona il testo e premi il tasto per convertire il layout.",
    "about_layouts", "Layout rilevati:",
    "about_no_layouts", "Nessun layout supportato rilevato",
    "no_layouts_warning", "Nessun layout di tastiera supportato rilevato.`n`nIl programma funzionerà in modalità limitata con conversione base EN↔RU.",
    "about_releases", "Scarica nuova versione",
    "about_help", "Aiuto",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latino",
    "category_cyrillic", "Cirillico",
    "category_greek", "Greco",
    "category_arabic", "Arabo",
    "category_hebrew", "Ebraico",
    "category_georgian", "Georgiano",
    "about_supported_langs", "40+ lingue supportate"
)

; Украинские переводы
Translations["uk"] := Map(
    "settings", "Налаштування",
    "about", "Про програму",
    "exit", "Вихід",
    "hotkey_label", "Гаряча клавіша:",
    "current_hotkey", "Поточна: ",
    "language_label", "Мова інтерфейсу:",
    "autorun_label", "Запускати разом з Windows",
    "save_btn", "Зберегти",
    "cancel_btn", "Скасувати",
    "close_btn", "Закрити",
    "hotkey_error", "Будь ласка, вкажіть гарячу клавішу.",
    "hotkey_register_error", "Не вдалося зареєструвати гарячу клавішу: ",
    "hotkey_used_error", "`n`nМожливо, вона вже використовується іншою програмою.`n`n",
    "registry_error", "Помилка запису в реєстр:`n",
    "about_title", "Про програму ",
    "about_desc", "Універсальний конвертер розкладок клавіатури",
    "about_hotkey", "Гаряча клавіша: ",
    "about_usage", "Виділіть текст і натисніть гарячу клавішу для перетворення розкладки.",
    "about_layouts", "Виявлені розкладки:",
    "about_no_layouts", "Підтримувані розкладки не виявлено",
    "no_layouts_warning", "Не виявлено підтримуваних розкладок клавіатури.`n`nПрограма працюватиме в обмеженому режимі з базовою конвертацією EN↔RU.",
    "about_releases", "Завантажити нову версію",
    "about_help", "Довідка",
    "about_feedback", "Зворотний зв'язок",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Латиниця",
    "category_cyrillic", "Кирилиця",
    "category_greek", "Грецька",
    "category_arabic", "Арабська",
    "category_hebrew", "Іврит",
    "category_georgian", "Грузинська",
    "about_supported_langs", "Підтримується 40+ мов"
)

; Польские переводы
Translations["pl"] := Map(
    "settings", "Ustawienia",
    "about", "O programie",
    "exit", "Wyjście",
    "hotkey_label", "Skrót klawiszowy:",
    "current_hotkey", "Aktualny: ",
    "language_label", "Język interfejsu:",
    "autorun_label", "Uruchom z Windows",
    "save_btn", "Zapisz",
    "cancel_btn", "Anuluj",
    "close_btn", "Zamknij",
    "hotkey_error", "Proszę określić skrót klawiszowy.",
    "hotkey_register_error", "Nie udało się zarejestrować skrótu: ",
    "hotkey_used_error", "`n`nMoże być już używany przez inną aplikację.`n`n",
    "registry_error", "Błąd zapisu do rejestru:`n",
    "about_title", "O programie ",
    "about_desc", "Uniwersalny konwerter układu klawiatury",
    "about_hotkey", "Skrót: ",
    "about_usage", "Zaznacz tekst i naciśnij skrót, aby przekonwertować układ.",
    "about_layouts", "Wykryte układy:",
    "about_no_layouts", "Nie wykryto obsługiwanych układów",
    "no_layouts_warning", "Nie wykryto obsługiwanych układów klawiatury.`n`nProgram będzie działał w trybie ograniczonym z podstawową konwersją EN↔RU.",
    "about_releases", "Pobierz nową wersję",
    "about_help", "Pomoc",
    "about_feedback", "Opinie",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Łacińskie",
    "category_cyrillic", "Cyrylica",
    "category_greek", "Grecki",
    "category_arabic", "Arabski",
    "category_hebrew", "Hebrajski",
    "category_georgian", "Gruziński",
    "about_supported_langs", "40+ obsługiwanych języków"
)

; Нидерландские переводы
Translations["nl"] := Map(
    "settings", "Instellingen",
    "about", "Over",
    "exit", "Afsluiten",
    "hotkey_label", "Sneltoets:",
    "current_hotkey", "Huidig: ",
    "language_label", "Interfacetaal:",
    "autorun_label", "Starten met Windows",
    "save_btn", "Opslaan",
    "cancel_btn", "Annuleren",
    "close_btn", "Sluiten",
    "hotkey_error", "Geef een sneltoets op.",
    "hotkey_register_error", "Kan sneltoets niet registreren: ",
    "hotkey_used_error", "`n`nMogelijk al in gebruik door een andere toepassing.`n`n",
    "registry_error", "Fout bij schrijven naar register:`n",
    "about_title", "Over ",
    "about_desc", "Universele toetsenbordindeling converter",
    "about_hotkey", "Sneltoets: ",
    "about_usage", "Selecteer tekst en druk op de sneltoets om de indeling te converteren.",
    "about_layouts", "Gedetecteerde indelingen:",
    "about_no_layouts", "Geen ondersteunde indelingen gedetecteerd",
    "no_layouts_warning", "Geen ondersteunde toetsenbordindelingen gedetecteerd.`n`nHet programma werkt in beperkte modus met basis EN↔RU conversie.",
    "about_releases", "Nieuwe versie downloaden",
    "about_help", "Hulp",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latijns",
    "category_cyrillic", "Cyrillisch",
    "category_greek", "Grieks",
    "category_arabic", "Arabisch",
    "category_hebrew", "Hebreeuws",
    "category_georgian", "Georgisch",
    "about_supported_langs", "40+ talen ondersteund"
)

; Турецкие переводы
Translations["tr"] := Map(
    "settings", "Ayarlar",
    "about", "Hakkında",
    "exit", "Çıkış",
    "hotkey_label", "Kısayol tuşu:",
    "current_hotkey", "Mevcut: ",
    "language_label", "Arayüz dili:",
    "autorun_label", "Windows ile başlat",
    "save_btn", "Kaydet",
    "cancel_btn", "İptal",
    "close_btn", "Kapat",
    "hotkey_error", "Lütfen bir kısayol tuşu belirtin.",
    "hotkey_register_error", "Kısayol tuşu kaydedilemedi: ",
    "hotkey_used_error", "`n`nBaşka bir uygulama tarafından kullanılıyor olabilir.`n`n",
    "registry_error", "Kayıt defterine yazma hatası:`n",
    "about_title", "Hakkında ",
    "about_desc", "Evrensel klavye düzeni dönüştürücü",
    "about_hotkey", "Kısayol: ",
    "about_usage", "Metni seçin ve düzeni dönüştürmek için kısayol tuşuna basın.",
    "about_layouts", "Algılanan düzenler:",
    "about_no_layouts", "Desteklenen düzen algılanmadı",
    "no_layouts_warning", "Desteklenen klavye düzeni algılanmadı.`n`nProgram temel EN↔RU dönüşümü ile sınırlı modda çalışacak.",
    "about_releases", "Yeni sürümü indir",
    "about_help", "Yardım",
    "about_feedback", "Geri bildirim",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latin",
    "category_cyrillic", "Kiril",
    "category_greek", "Yunan",
    "category_arabic", "Arapça",
    "category_hebrew", "İbranice",
    "category_georgian", "Gürcü",
    "about_supported_langs", "40+ dil destekleniyor"
)

; Китайские переводы
Translations["zh"] := Map(
    "settings", "设置",
    "about", "关于",
    "exit", "退出",
    "hotkey_label", "快捷键:",
    "current_hotkey", "当前: ",
    "language_label", "界面语言:",
    "autorun_label", "开机启动",
    "save_btn", "保存",
    "cancel_btn", "取消",
    "close_btn", "关闭",
    "hotkey_error", "请指定快捷键。",
    "hotkey_register_error", "无法注册快捷键: ",
    "hotkey_used_error", "`n`n可能已被其他应用程序使用。`n`n",
    "registry_error", "写入注册表错误:`n",
    "about_title", "关于 ",
    "about_desc", "通用键盘布局转换器",
    "about_hotkey", "快捷键: ",
    "about_usage", "选择文本并按快捷键转换布局。",
    "about_layouts", "检测到的布局:",
    "about_no_layouts", "未检测到支持的布局",
    "no_layouts_warning", "未检测到支持的键盘布局。`n`n程序将在有限模式下运行，仅支持基本的EN↔RU转换。",
    "about_releases", "下载新版本",
    "about_help", "帮助",
    "about_feedback", "反馈",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "拉丁语",
    "category_cyrillic", "西里尔语",
    "category_greek", "希腊语",
    "category_arabic", "阿拉伯语",
    "category_hebrew", "希伯来语",
    "category_georgian", "格鲁吉亚语",
    "about_supported_langs", "支持40+种语言"
)

; Японские переводы
Translations["ja"] := Map(
    "settings", "設定",
    "about", "について",
    "exit", "終了",
    "hotkey_label", "ホットキー:",
    "current_hotkey", "現在: ",
    "language_label", "インターフェース言語:",
    "autorun_label", "Windowsと同時に起動",
    "save_btn", "保存",
    "cancel_btn", "キャンセル",
    "close_btn", "閉じる",
    "hotkey_error", "ホットキーを指定してください。",
    "hotkey_register_error", "ホットキーの登録に失敗しました: ",
    "hotkey_used_error", "`n`n他のアプリケーションで使用されている可能性があります。`n`n",
    "registry_error", "レジストリ書き込みエラー:`n",
    "about_title", "について ",
    "about_desc", "ユニバーサルキーボードレイアウトコンバーター",
    "about_hotkey", "ホットキー: ",
    "about_usage", "テキストを選択してホットキーを押すとレイアウトが変換されます。",
    "about_layouts", "検出されたレイアウト:",
    "about_no_layouts", "サポートされているレイアウトが検出されませんでした",
    "no_layouts_warning", "サポートされているキーボードレイアウトが検出されませんでした。`n`n基本的なEN↔RU変換の制限モードで動作します。",
    "about_releases", "新しいバージョンをダウンロード",
    "about_help", "ヘルプ",
    "about_feedback", "フィードバック",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "ラテン語",
    "category_cyrillic", "キリル語",
    "category_greek", "ギリシャ語",
    "category_arabic", "アラビア語",
    "category_hebrew", "ヘブライ語",
    "category_georgian", "ジョージア語",
    "about_supported_langs", "40以上の言語をサポート"
)

; Чешские переводы
Translations["cs"] := Map(
    "settings", "Nastavení",
    "about", "O aplikaci",
    "exit", "Ukončit",
    "hotkey_label", "Klávesová zkratka:",
    "current_hotkey", "Aktuální: ",
    "language_label", "Jazyk rozhraní:",
    "autorun_label", "Spustit s Windows",
    "save_btn", "Uložit",
    "cancel_btn", "Zrušit",
    "close_btn", "Zavřít",
    "hotkey_error", "Zadejte klávesovou zkratku.",
    "hotkey_register_error", "Nepodařilo se zaregistrovat zkratku: ",
    "hotkey_used_error", "`n`nMožná je již používána jinou aplikací.`n`n",
    "registry_error", "Chyba zápisu do registru:`n",
    "about_title", "O aplikaci ",
    "about_desc", "Univerzální převodník rozložení klávesnice",
    "about_hotkey", "Zkratka: ",
    "about_usage", "Vyberte text a stiskněte zkratku pro převod rozložení.",
    "about_layouts", "Zjištěná rozložení:",
    "about_no_layouts", "Nebylo zjištěno žádné podporované rozložení",
    "no_layouts_warning", "Nebylo zjištěno žádné podporované rozložení klávesnice.`n`nProgram bude pracovat v omezeném režimu se základním převodem EN↔RU.",
    "about_releases", "Stáhnout novou verzi",
    "about_help", "Nápověda",
    "about_feedback", "Zpětná vazba",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latinské",
    "category_cyrillic", "Cyrilice",
    "category_greek", "Řecké",
    "category_arabic", "Arabské",
    "category_hebrew", "Hebrejské",
    "category_georgian", "Gruzínské",
    "about_supported_langs", "40+ podporovaných jazyků"
)

; Словацкие переводы
Translations["sk"] := Map(
    "settings", "Nastavenia",
    "about", "O aplikácii",
    "exit", "Ukončiť",
    "hotkey_label", "Klávesová skratka:",
    "current_hotkey", "Aktuálna: ",
    "language_label", "Jazyk rozhrania:",
    "autorun_label", "Spustiť s Windows",
    "save_btn", "Uložiť",
    "cancel_btn", "Zrušiť",
    "close_btn", "Zavrieť",
    "hotkey_error", "Zadajte klávesovú skratku.",
    "hotkey_register_error", "Nepodarilo sa zaregistrovať skratku: ",
    "hotkey_used_error", "`n`nMožno je už používaná inou aplikáciou.`n`n",
    "registry_error", "Chyba zápisu do registra:`n",
    "about_title", "O aplikácii ",
    "about_desc", "Univerzálny prevodník rozloženia klávesnice",
    "about_hotkey", "Skratka: ",
    "about_usage", "Vyberte text a stlačte skratku pre prevod rozloženia.",
    "about_layouts", "Zistené rozloženia:",
    "about_no_layouts", "Nebolo zistené žiadne podporované rozloženie",
    "no_layouts_warning", "Nebolo zistené žiadne podporované rozloženie klávesnice.`n`nProgram bude pracovať v obmedzenom režime so základným prevodom EN↔RU.",
    "about_releases", "Stiahnuť novú verziu",
    "about_help", "Pomocník",
    "about_feedback", "Spätná väzba",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latinské",
    "category_cyrillic", "Cyrilika",
    "category_greek", "Grécke",
    "category_arabic", "Arabské",
    "category_hebrew", "Hebrejské",
    "category_georgian", "Gruzínske",
    "about_supported_langs", "40+ podporovaných jazykov"
)

; Словенские переводы
Translations["sl"] := Map(
    "settings", "Nastavitve",
    "about", "O programu",
    "exit", "Izhod",
    "hotkey_label", "Bližnjica:",
    "current_hotkey", "Trenutna: ",
    "language_label", "Jezik vmesnika:",
    "autorun_label", "Zaženi z Windows",
    "save_btn", "Shrani",
    "cancel_btn", "Prekliči",
    "close_btn", "Zapri",
    "hotkey_error", "Navedite bližnjico.",
    "hotkey_register_error", "Bližnjice ni bilo mogoče registrirati: ",
    "hotkey_used_error", "`n`nMorda jo že uporablja druga aplikacija.`n`n",
    "registry_error", "Napaka pri pisanju v register:`n",
    "about_title", "O programu ",
    "about_desc", "Univerzalni pretvornik razporeditve tipkovnice",
    "about_hotkey", "Bližnjica: ",
    "about_usage", "Izberite besedilo in pritisnite bližnjico za pretvorbo razporeditve.",
    "about_layouts", "Zaznane razporeditve:",
    "about_no_layouts", "Ni zaznanih podprtih razporeditev",
    "no_layouts_warning", "Ni zaznanih podprtih razporeditev tipkovnice.`n`nProgram bo deloval v omejenem načinu z osnovno pretvorbo EN↔RU.",
    "about_releases", "Prenesi novo različico",
    "about_help", "Pomoč",
    "about_feedback", "Povratne informacije",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latinica",
    "category_cyrillic", "Cirilica",
    "category_greek", "Grščina",
    "category_arabic", "Arabščina",
    "category_hebrew", "Hebrejščina",
    "category_georgian", "Gruzinščina",
    "about_supported_langs", "40+ podprtih jezikov"
)

; Венгерские переводы
Translations["hu"] := Map(
    "settings", "Beállítások",
    "about", "Névjegy",
    "exit", "Kilépés",
    "hotkey_label", "Gyorsbillentyű:",
    "current_hotkey", "Jelenlegi: ",
    "language_label", "Felület nyelve:",
    "autorun_label", "Indítás a Windows-szal",
    "save_btn", "Mentés",
    "cancel_btn", "Mégse",
    "close_btn", "Bezárás",
    "hotkey_error", "Adjon meg egy gyorsbillentyűt.",
    "hotkey_register_error", "Nem sikerült regisztrálni a gyorsbillentyűt: ",
    "hotkey_used_error", "`n`nLehet, hogy már egy másik alkalmazás használja.`n`n",
    "registry_error", "Hiba a registry írása közben:`n",
    "about_title", "Névjegy ",
    "about_desc", "Univerzális billentyűzet-elrendezés konverter",
    "about_hotkey", "Gyorsbillentyű: ",
    "about_usage", "Jelölje ki a szöveget és nyomja meg a gyorsbillentyűt az elrendezés konvertálásához.",
    "about_layouts", "Észlelt elrendezések:",
    "about_no_layouts", "Nem észlelhető támogatott elrendezés",
    "no_layouts_warning", "Nem észlelhető támogatott billentyűzet-elrendezés.`n`nA program korlátozott módban fog működni alapvető EN↔RU konverzióval.",
    "about_releases", "Új verzió letöltése",
    "about_help", "Súgó",
    "about_feedback", "Visszajelzés",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latin",
    "category_cyrillic", "Cirill",
    "category_greek", "Görög",
    "category_arabic", "Arab",
    "category_hebrew", "Héber",
    "category_georgian", "Grúz",
    "about_supported_langs", "40+ támogatott nyelv"
)

; Румынские переводы
Translations["ro"] := Map(
    "settings", "Setări",
    "about", "Despre",
    "exit", "Ieșire",
    "hotkey_label", "Tastă rapidă:",
    "current_hotkey", "Actuală: ",
    "language_label", "Limba interfeței:",
    "autorun_label", "Pornire cu Windows",
    "save_btn", "Salvează",
    "cancel_btn", "Anulează",
    "close_btn", "Închide",
    "hotkey_error", "Specificați o tastă rapidă.",
    "hotkey_register_error", "Nu s-a putut înregistra tasta rapidă: ",
    "hotkey_used_error", "`n`nPoate fi deja folosită de altă aplicație.`n`n",
    "registry_error", "Eroare la scrierea în registru:`n",
    "about_title", "Despre ",
    "about_desc", "Convertor universal de aranjament tastatură",
    "about_hotkey", "Tastă rapidă: ",
    "about_usage", "Selectați textul și apăsați tasta rapidă pentru a converti aranjamentul.",
    "about_layouts", "Aranjamente detectate:",
    "about_no_layouts", "Nu s-au detectat aranjamente suportate",
    "no_layouts_warning", "Nu s-au detectat aranjamente de tastatură suportate.`n`nProgramul va funcționa în mod limitat cu conversie de bază EN↔RU.",
    "about_releases", "Descarcă versiune nouă",
    "about_help", "Ajutor",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latină",
    "category_cyrillic", "Chirilică",
    "category_greek", "Greacă",
    "category_arabic", "Arabă",
    "category_hebrew", "Ebraică",
    "category_georgian", "Georgiană",
    "about_supported_langs", "40+ limbi suportate"
)

; Хорватские переводы
Translations["hr"] := Map(
    "settings", "Postavke",
    "about", "O programu",
    "exit", "Izlaz",
    "hotkey_label", "Prečac:",
    "current_hotkey", "Trenutni: ",
    "language_label", "Jezik sučelja:",
    "autorun_label", "Pokreni s Windowsom",
    "save_btn", "Spremi",
    "cancel_btn", "Odustani",
    "close_btn", "Zatvori",
    "hotkey_error", "Navedite prečac.",
    "hotkey_register_error", "Nije moguće registrirati prečac: ",
    "hotkey_used_error", "`n`nMožda ga već koristi druga aplikacija.`n`n",
    "registry_error", "Pogreška pri pisanju u registar:`n",
    "about_title", "O programu ",
    "about_desc", "Univerzalni pretvarač rasporeda tipkovnice",
    "about_hotkey", "Prečac: ",
    "about_usage", "Odaberite tekst i pritisnite prečac za pretvaranje rasporeda.",
    "about_layouts", "Otkriveni rasporedi:",
    "about_no_layouts", "Nije otkriven nijedan podržani raspored",
    "no_layouts_warning", "Nije otkriven nijedan podržani raspored tipkovnice.`n`nProgram će raditi u ograničenom načinu s osnovnom EN↔RU konverzijom.",
    "about_releases", "Preuzmi novu verziju",
    "about_help", "Pomoć",
    "about_feedback", "Povratne informacije",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latinica",
    "category_cyrillic", "Ćirilica",
    "category_greek", "Grčki",
    "category_arabic", "Arapski",
    "category_hebrew", "Hebrejski",
    "category_georgian", "Gruzijski",
    "about_supported_langs", "40+ podržanih jezika"
)

; Финские переводы
Translations["fi"] := Map(
    "settings", "Asetukset",
    "about", "Tietoja",
    "exit", "Poistu",
    "hotkey_label", "Pikanäppäin:",
    "current_hotkey", "Nykyinen: ",
    "language_label", "Käyttöliittymän kieli:",
    "autorun_label", "Käynnistä Windowsin kanssa",
    "save_btn", "Tallenna",
    "cancel_btn", "Peruuta",
    "close_btn", "Sulje",
    "hotkey_error", "Määritä pikanäppäin.",
    "hotkey_register_error", "Pikanäppäintä ei voitu rekisteröidä: ",
    "hotkey_used_error", "`n`nSitä saattaa jo käyttää toinen sovellus.`n`n",
    "registry_error", "Virhe rekisteriin kirjoitettaessa:`n",
    "about_title", "Tietoja ",
    "about_desc", "Universaali näppäimistöasettelun muunnin",
    "about_hotkey", "Pikanäppäin: ",
    "about_usage", "Valitse teksti ja paina pikanäppäintä muuntaaksesi asettelun.",
    "about_layouts", "Havaitut asettelut:",
    "about_no_layouts", "Tuettuja asetteluja ei havaittu",
    "no_layouts_warning", "Tuettuja näppäimistöasetteluja ei havaittu.`n`nOhjelma toimii rajoitetussa tilassa perus EN↔RU-muunnoksella.",
    "about_releases", "Lataa uusi versio",
    "about_help", "Ohje",
    "about_feedback", "Palaute",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latinalainen",
    "category_cyrillic", "Kyrillinen",
    "category_greek", "Kreikkalainen",
    "category_arabic", "Arabialainen",
    "category_hebrew", "Heprealainen",
    "category_georgian", "Georgialainen",
    "about_supported_langs", "40+ tuettua kieltä"
)

; Шведские переводы
Translations["sv"] := Map(
    "settings", "Inställningar",
    "about", "Om",
    "exit", "Avsluta",
    "hotkey_label", "Snabbtangent:",
    "current_hotkey", "Aktuell: ",
    "language_label", "Gränssnittsspråk:",
    "autorun_label", "Starta med Windows",
    "save_btn", "Spara",
    "cancel_btn", "Avbryt",
    "close_btn", "Stäng",
    "hotkey_error", "Ange en snabbtangent.",
    "hotkey_register_error", "Kunde inte registrera snabbtangenten: ",
    "hotkey_used_error", "`n`nDen kanske redan används av ett annat program.`n`n",
    "registry_error", "Fel vid skrivning till registret:`n",
    "about_title", "Om ",
    "about_desc", "Universell tangentbordslayoutkonverterare",
    "about_hotkey", "Snabbtangent: ",
    "about_usage", "Markera text och tryck på snabbtangenten för att konvertera layouten.",
    "about_layouts", "Upptäckta layouter:",
    "about_no_layouts", "Inga stödda layouter upptäcktes",
    "no_layouts_warning", "Inga stödda tangentbordslayouter upptäcktes.`n`nProgrammet kommer att fungera i begränsat läge med grundläggande EN↔RU-konvertering.",
    "about_releases", "Ladda ner ny version",
    "about_help", "Hjälp",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latinska",
    "category_cyrillic", "Kyrilliska",
    "category_greek", "Grekiska",
    "category_arabic", "Arabiska",
    "category_hebrew", "Hebreiska",
    "category_georgian", "Georgiska",
    "about_supported_langs", "40+ språk stöds"
)

; Норвежские переводы
Translations["no"] := Map(
    "settings", "Innstillinger",
    "about", "Om",
    "exit", "Avslutt",
    "hotkey_label", "Hurtigtast:",
    "current_hotkey", "Gjeldende: ",
    "language_label", "Grensesnittspråk:",
    "autorun_label", "Start med Windows",
    "save_btn", "Lagre",
    "cancel_btn", "Avbryt",
    "close_btn", "Lukk",
    "hotkey_error", "Angi en hurtigtast.",
    "hotkey_register_error", "Kunne ikke registrere hurtigtasten: ",
    "hotkey_used_error", "`n`nDen brukes kanskje allerede av et annet program.`n`n",
    "registry_error", "Feil ved skriving til registret:`n",
    "about_title", "Om ",
    "about_desc", "Universell tastaturlayoutkonverterer",
    "about_hotkey", "Hurtigtast: ",
    "about_usage", "Merk tekst og trykk hurtigtasten for å konvertere layouten.",
    "about_layouts", "Oppdagede layouter:",
    "about_no_layouts", "Ingen støttede layouter oppdaget",
    "no_layouts_warning", "Ingen støttede tastaturlayouter oppdaget.`n`nProgrammet vil fungere i begrenset modus med grunnleggende EN↔RU-konvertering.",
    "about_releases", "Last ned ny versjon",
    "about_help", "Hjelp",
    "about_feedback", "Tilbakemelding",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latinsk",
    "category_cyrillic", "Kyrillisk",
    "category_greek", "Gresk",
    "category_arabic", "Arabisk",
    "category_hebrew", "Hebraisk",
    "category_georgian", "Georgisk",
    "about_supported_langs", "40+ støttede språk"
)

; Датские переводы
Translations["da"] := Map(
    "settings", "Indstillinger",
    "about", "Om",
    "exit", "Afslut",
    "hotkey_label", "Genvejstast:",
    "current_hotkey", "Aktuel: ",
    "language_label", "Grænsefladesprog:",
    "autorun_label", "Start med Windows",
    "save_btn", "Gem",
    "cancel_btn", "Annuller",
    "close_btn", "Luk",
    "hotkey_error", "Angiv en genvejstast.",
    "hotkey_register_error", "Kunne ikke registrere genvejstasten: ",
    "hotkey_used_error", "`n`nDen bruges måske allerede af et andet program.`n`n",
    "registry_error", "Fejl ved skrivning til registret:`n",
    "about_title", "Om ",
    "about_desc", "Universel tastaturlayoutkonverter",
    "about_hotkey", "Genvejstast: ",
    "about_usage", "Vælg tekst og tryk på genvejstasten for at konvertere layoutet.",
    "about_layouts", "Registrerede layouts:",
    "about_no_layouts", "Ingen understøttede layouts registreret",
    "no_layouts_warning", "Ingen understøttede tastaturlayouts registreret.`n`nProgrammet vil fungere i begrænset tilstand med grundlæggende EN↔RU-konvertering.",
    "about_releases", "Download ny version",
    "about_help", "Hjælp",
    "about_feedback", "Feedback",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latinsk",
    "category_cyrillic", "Kyrillisk",
    "category_greek", "Græsk",
    "category_arabic", "Arabisk",
    "category_hebrew", "Hebraisk",
    "category_georgian", "Georgisk",
    "about_supported_langs", "40+ understøttede sprog"
)

; Исландские переводы
Translations["is"] := Map(
    "settings", "Stillingar",
    "about", "Um",
    "exit", "Hætta",
    "hotkey_label", "Flýtilykill:",
    "current_hotkey", "Núverandi: ",
    "language_label", "Viðmótsmál:",
    "autorun_label", "Ræsa með Windows",
    "save_btn", "Vista",
    "cancel_btn", "Hætta við",
    "close_btn", "Loka",
    "hotkey_error", "Tilgreindu flýtilykil.",
    "hotkey_register_error", "Ekki tókst að skrá flýtilykil: ",
    "hotkey_used_error", "`n`nHann gæti þegar verið í notkun af öðru forriti.`n`n",
    "registry_error", "Villa við að skrifa í skrásetninguna:`n",
    "about_title", "Um ",
    "about_desc", "Alhliða lyklaborðsuppsetningarbreytir",
    "about_hotkey", "Flýtilykill: ",
    "about_usage", "Veldu texta og ýttu á flýtilykilinn til að breyta uppsetningu.",
    "about_layouts", "Greindar uppsetningar:",
    "about_no_layouts", "Engar studdar uppsetningar greindust",
    "no_layouts_warning", "Engar studdar lyklaborðsuppsetningar greindust.`n`nForritið mun starfa í takmörkuðum ham með grunnbreytingu EN↔RU.",
    "about_releases", "Sækja nýja útgáfu",
    "about_help", "Hjálp",
    "about_feedback", "Endurgjöf",
    "lang_ru", "Русский",
    "lang_en", "English",
    "lang_de", "Deutsch",
    "lang_fr", "Français",
    "lang_es", "Español",
    "lang_pt", "Português",
    "lang_it", "Italiano",
    "lang_nl", "Nederlands",
    "lang_pl", "Polski",
    "lang_cs", "Čeština",
    "lang_sk", "Slovenčina",
    "lang_sl", "Slovenščina",
    "lang_hu", "Magyar",
    "lang_ro", "Română",
    "lang_bg", "Български",
    "lang_sr", "Српски",
    "lang_hr", "Hrvatski",
    "lang_el", "Ελληνικά",
    "lang_fi", "Suomi",
    "lang_sv", "Svenska",
    "lang_no", "Norsk",
    "lang_da", "Dansk",
    "lang_is", "Íslenska",
    "lang_uk", "Українська",
    "lang_be", "Беларуская",
    "lang_kk", "Қазақша",
    "lang_ky", "Кыргызча",
    "lang_tg", "Тоҷикӣ",
    "lang_uz", "Oʻzbekcha",
    "lang_mk", "Македонски",
    "lang_tr", "Türkçe",
    "lang_ar", "العربية",
    "lang_he", "עברית",
    "lang_fa", "فارسی",
    "lang_ka", "ქართული",
    "lang_ja", "日本語",
    "lang_ko", "한국어",
    "lang_zh", "中文",
    "lang_th", "ไทย",
    "lang_vi", "Tiếng Việt",
    "lang_mo", "Moldovenească",
    "category_latin", "Latneska",
    "category_cyrillic", "Kýrillíska",
    "category_greek", "Gríska",
    "category_arabic", "Arabíska",
    "category_hebrew", "Hebreska",
    "category_georgian", "Georgíska",
    "about_supported_langs", "40+ studd tungumál"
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
; БАЗА ДАННЫХ РАСКЛАДОК КЛАВИАТУРЫ
; ============================================================

; Метаданные языков: LANGID → {code, name, category}
; LANGID - это младшие 16 бит HKL (Handle to Keyboard Layout)
global LayoutInfo := Map(
    ; Латиница (QWERTY)
    0x0409, {code: "en", name: "English", category: "latin"},
    0x0809, {code: "en-gb", name: "English UK", category: "latin"},
    0x040C, {code: "fr", name: "Français", category: "latin"},
    0x0407, {code: "de", name: "Deutsch", category: "latin"},
    0x0410, {code: "it", name: "Italiano", category: "latin"},
    0x040A, {code: "es", name: "Español", category: "latin"},
    0x0416, {code: "pt-br", name: "Português (Brasil)", category: "latin"},
    0x0816, {code: "pt", name: "Português", category: "latin"},
    0x0413, {code: "nl", name: "Nederlands", category: "latin"},
    0x0415, {code: "pl", name: "Polski", category: "latin"},
    0x0405, {code: "cs", name: "Čeština", category: "latin"},
    0x041B, {code: "sk", name: "Slovenčina", category: "latin"},
    0x0424, {code: "sl", name: "Slovenščina", category: "latin"},
    0x040E, {code: "hu", name: "Magyar", category: "latin"},
    0x0418, {code: "ro", name: "Română", category: "latin"},
    0x041A, {code: "hr", name: "Hrvatski", category: "latin"},
    0x040B, {code: "fi", name: "Suomi", category: "latin"},
    0x041D, {code: "sv", name: "Svenska", category: "latin"},
    0x0414, {code: "no", name: "Norsk", category: "latin"},
    0x0406, {code: "da", name: "Dansk", category: "latin"},
    0x040F, {code: "is", name: "Íslenska", category: "latin"},
    0x041F, {code: "tr", name: "Türkçe", category: "latin"},
    ; Кириллица
    0x0419, {code: "ru", name: "Русский", category: "cyrillic"},
    0x0422, {code: "uk", name: "Українська", category: "cyrillic"},
    0x0423, {code: "be", name: "Беларуская", category: "cyrillic"},
    0x043F, {code: "kk", name: "Қазақша", category: "cyrillic"},
    0x0440, {code: "ky", name: "Кыргызча", category: "cyrillic"},
    0x0428, {code: "tg", name: "Тоҷикӣ", category: "cyrillic"},
    0x0843, {code: "uz", name: "Ўзбекча", category: "cyrillic"},
    0x0C1A, {code: "sr", name: "Српски", category: "cyrillic"},
    0x0402, {code: "bg", name: "Български", category: "cyrillic"},
    0x042F, {code: "mk", name: "Македонски", category: "cyrillic"},
    ; Греческий
    0x0408, {code: "el", name: "Ελληνικά", category: "greek"},
    ; Другие алфавиты
    0x0401, {code: "ar", name: "العربية", category: "arabic"},
    0x040D, {code: "he", name: "עברית", category: "hebrew"},
    0x0429, {code: "fa", name: "فارسی", category: "arabic"},
    0x0437, {code: "ka", name: "ქართული", category: "georgian"}
)

; Массив установленных раскладок (заполняется при инициализации)
global InstalledLayouts := []

; Unicode диапазоны для определения категории символа
; Каждая категория содержит массив диапазонов [начало, конец]
global CharRanges := Map(
    "latin", [
        [0x0041, 0x005A],   ; A-Z (латинские заглавные)
        [0x0061, 0x007A],   ; a-z (латинские строчные)
        [0x00C0, 0x00FF],   ; Latin Extended-A (À-ÿ)
        [0x0100, 0x017F],   ; Latin Extended-A (Ā-ſ)
        [0x0180, 0x024F]    ; Latin Extended-B
    ],
    "cyrillic", [
        [0x0400, 0x04FF],   ; Кириллица основная
        [0x0500, 0x052F]    ; Кириллица дополнительная
    ],
    "greek", [
        [0x0370, 0x03FF],   ; Греческий и коптский
        [0x1F00, 0x1FFF]    ; Греческий расширенный
    ],
    "arabic", [
        [0x0600, 0x06FF],   ; Арабский основной
        [0x0750, 0x077F],   ; Арабский дополнительный
        [0x08A0, 0x08FF],   ; Арабский расширенный-A
        [0xFB50, 0xFDFF],   ; Arabic Presentation Forms-A
        [0xFE70, 0xFEFF]    ; Arabic Presentation Forms-B
    ],
    "hebrew", [
        [0x0590, 0x05FF],   ; Иврит
        [0xFB1D, 0xFB4F]    ; Hebrew Presentation Forms
    ],
    "georgian", [
        [0x10A0, 0x10FF],   ; Грузинский
        [0x2D00, 0x2D2F]    ; Грузинский дополнительный
    ]
)

; ============================================================
; ПОЗИЦИОННЫЕ РАСКЛАДКИ КЛАВИАТУРЫ
; ============================================================

; Позиции клавиш на стандартной клавиатуре
; Каждая раскладка содержит Map: позиция → [символ_без_shift, символ_с_shift]
global KeyboardLayouts := Map()

; Инициализация раскладок
InitKeyboardLayouts()

InitKeyboardLayouts() {
    global KeyboardLayouts
    
    ; === АНГЛИЙСКАЯ РАСКЛАДКА (US QWERTY) ===
    KeyboardLayouts["en"] := Map(
        ; Ряд цифр
        "grave", ["``", "~"],
        "1", ["1", "!"],
        "2", ["2", "@"],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "^"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["[", "{"],
        "rbracket", ["]", "}"],
        "backslash", ["\", "|"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", [";", ":"],
        "quote", ["'", "`""],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", "<"],
        "period", [".", ">"],
        "slash", ["/", "?"]
    )
    
    ; === АНГЛИЙСКАЯ РАСКЛАДКА (UK QWERTY) ===
    KeyboardLayouts["en-gb"] := Map(
        ; Ряд цифр
        "grave", ["``", "¬"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "£"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "^"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["[", "{"],
        "rbracket", ["]", "}"],
        "backslash", ["#", "~"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", [";", ":"],
        "quote", ["'", "@"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", "<"],
        "period", [".", ">"],
        "slash", ["/", "?"]
    )
    
    ; === РУССКАЯ РАСКЛАДКА (ЙЦУКЕН) ===
    KeyboardLayouts["ru"] := Map(
        ; Ряд цифр
        "grave", ["ё", "Ё"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "№"],
        "4", ["4", ";"],
        "5", ["5", "%"],
        "6", ["6", ":"],
        "7", ["7", "?"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["й", "Й"],
        "w", ["ц", "Ц"],
        "e", ["у", "У"],
        "r", ["к", "К"],
        "t", ["е", "Е"],
        "y", ["н", "Н"],
        "u", ["г", "Г"],
        "i", ["ш", "Ш"],
        "o", ["щ", "Щ"],
        "p", ["з", "З"],
        "lbracket", ["х", "Х"],
        "rbracket", ["ъ", "Ъ"],
        "backslash", ["\", "/"],
        ; Средний буквенный ряд
        "a", ["ф", "Ф"],
        "s", ["ы", "Ы"],
        "d", ["в", "В"],
        "f", ["а", "А"],
        "g", ["п", "П"],
        "h", ["р", "Р"],
        "j", ["о", "О"],
        "k", ["л", "Л"],
        "l", ["д", "Д"],
        "semicolon", ["ж", "Ж"],
        "quote", ["э", "Э"],
        ; Нижний буквенный ряд
        "z", ["я", "Я"],
        "x", ["ч", "Ч"],
        "c", ["с", "С"],
        "v", ["м", "М"],
        "b", ["и", "И"],
        "n", ["т", "Т"],
        "m", ["ь", "Ь"],
        "comma", ["б", "Б"],
        "period", ["ю", "Ю"],
        "slash", [".", ","]
    )
    
    ; === НЕМЕЦКАЯ РАСКЛАДКА (QWERTZ) ===
    KeyboardLayouts["de"] := Map(
        ; Ряд цифр
        "grave", ["^", "°"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "§"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["ß", "?"],
        "equal", ["´", "``"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["z", "Z"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["ü", "Ü"],
        "rbracket", ["+", "*"],
        "backslash", ["#", "'"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ö", "Ö"],
        "quote", ["ä", "Ä"],
        ; Нижний буквенный ряд
        "z", ["y", "Y"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ФРАНЦУЗСКАЯ РАСКЛАДКА (AZERTY) ===
    KeyboardLayouts["fr"] := Map(
        ; Ряд цифр
        "grave", ["²", ""],
        "1", ["&", "1"],
        "2", ["é", "2"],
        "3", ["`"", "3"],
        "4", ["'", "4"],
        "5", ["(", "5"],
        "6", ["-", "6"],
        "7", ["è", "7"],
        "8", ["_", "8"],
        "9", ["ç", "9"],
        "0", ["à", "0"],
        "minus", [")", "°"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["a", "A"],
        "w", ["z", "Z"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["^", "¨"],
        "rbracket", ["$", "£"],
        "backslash", ["*", "µ"],
        ; Средний буквенный ряд
        "a", ["q", "Q"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["m", "M"],
        "quote", ["ù", "%"],
        ; Нижний буквенный ряд
        "z", ["w", "W"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", [",", "?"],
        "comma", [";", "."],
        "period", [":", "/"],
        "slash", ["!", "§"]
    )
    
    ; === УКРАИНСКАЯ РАСКЛАДКА ===
    KeyboardLayouts["uk"] := Map(
        ; Ряд цифр
        "grave", ["'", "₴"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "№"],
        "4", ["4", ";"],
        "5", ["5", "%"],
        "6", ["6", ":"],
        "7", ["7", "?"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["й", "Й"],
        "w", ["ц", "Ц"],
        "e", ["у", "У"],
        "r", ["к", "К"],
        "t", ["е", "Е"],
        "y", ["н", "Н"],
        "u", ["г", "Г"],
        "i", ["ш", "Ш"],
        "o", ["щ", "Щ"],
        "p", ["з", "З"],
        "lbracket", ["х", "Х"],
        "rbracket", ["ї", "Ї"],
        "backslash", ["ґ", "Ґ"],
        ; Средний буквенный ряд
        "a", ["ф", "Ф"],
        "s", ["і", "І"],
        "d", ["в", "В"],
        "f", ["а", "А"],
        "g", ["п", "П"],
        "h", ["р", "Р"],
        "j", ["о", "О"],
        "k", ["л", "Л"],
        "l", ["д", "Д"],
        "semicolon", ["ж", "Ж"],
        "quote", ["є", "Є"],
        ; Нижний буквенный ряд
        "z", ["я", "Я"],
        "x", ["ч", "Ч"],
        "c", ["с", "С"],
        "v", ["м", "М"],
        "b", ["и", "И"],
        "n", ["т", "Т"],
        "m", ["ь", "Ь"],
        "comma", ["б", "Б"],
        "period", ["ю", "Ю"],
        "slash", [".", ","]
    )
    
    ; === ИСПАНСКАЯ РАСКЛАДКА (QWERTY) ===
    KeyboardLayouts["es"] := Map(
        ; Ряд цифр
        "grave", ["º", "ª"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "·"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["'", "?"],
        "equal", ["¡", "¿"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["``", "^"],
        "rbracket", ["+", "*"],
        "backslash", ["ç", "Ç"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ñ", "Ñ"],
        "quote", ["´", "¨"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ИТАЛЬЯНСКАЯ РАСКЛАДКА (QWERTY) ===
    KeyboardLayouts["it"] := Map(
        ; Ряд цифр
        "grave", ["\", "|"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "£"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["'", "?"],
        "equal", ["ì", "^"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["è", "é"],
        "rbracket", ["+", "*"],
        "backslash", ["ù", "§"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ò", "ç"],
        "quote", ["à", "°"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ПОЛЬСКАЯ РАСКЛАДКА (Programmers) ===
    KeyboardLayouts["pl"] := Map(
        ; Ряд цифр (базовая QWERTY, польские символы через AltGr)
        "grave", ["``", "~"],
        "1", ["1", "!"],
        "2", ["2", "@"],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "^"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["[", "{"],
        "rbracket", ["]", "}"],
        "backslash", ["\", "|"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", [";", ":"],
        "quote", ["'", "`""],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", "<"],
        "period", [".", ">"],
        "slash", ["/", "?"]
    )
    
    ; === НИДЕРЛАНДСКАЯ РАСКЛАДКА (QWERTY) ===
    KeyboardLayouts["nl"] := Map(
        ; Ряд цифр
        "grave", ["@", "§"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "_"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "'"],
        "minus", ["/", "?"],
        "equal", ["°", "~"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["¨", "^"],
        "rbracket", ["*", "|"],
        "backslash", ["<", ">"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["+", "±"],
        "quote", ["´", "``"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "="]
    )
    
    ; === ПОРТУГАЛЬСКАЯ РАСКЛАДКА (Европейская) ===
    KeyboardLayouts["pt"] := Map(
        ; Ряд цифр
        "grave", ["\", "|"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["'", "?"],
        "equal", ["«", "»"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["+", "*"],
        "rbracket", ["´", "``"],
        "backslash", ["~", "^"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ç", "Ç"],
        "quote", ["º", "ª"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ПОРТУГАЛЬСКАЯ РАСКЛАДКА (Бразильская ABNT2) ===
    KeyboardLayouts["pt-br"] := Map(
        ; Ряд цифр
        "grave", ["'", "`""],
        "1", ["1", "!"],
        "2", ["2", "@"],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "¨"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["´", "``"],
        "rbracket", ["[", "{"],
        "backslash", ["]", "}"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ç", "Ç"],
        "quote", ["~", "^"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", "<"],
        "period", [".", ">"],
        "slash", [";", ":"]
    )
    
    ; === БЕЛОРУССКАЯ РАСКЛАДКА ===
    KeyboardLayouts["be"] := Map(
        ; Ряд цифр
        "grave", ["ё", "Ё"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "№"],
        "4", ["4", ";"],
        "5", ["5", "%"],
        "6", ["6", ":"],
        "7", ["7", "?"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["й", "Й"],
        "w", ["ц", "Ц"],
        "e", ["у", "У"],
        "r", ["к", "К"],
        "t", ["е", "Е"],
        "y", ["н", "Н"],
        "u", ["г", "Г"],
        "i", ["ш", "Ш"],
        "o", ["щ", "Щ"],
        "p", ["з", "З"],
        "lbracket", ["х", "Х"],
        "rbracket", ["'", "'"],
        "backslash", ["\", "/"],
        ; Средний буквенный ряд
        "a", ["ф", "Ф"],
        "s", ["ы", "Ы"],
        "d", ["в", "В"],
        "f", ["а", "А"],
        "g", ["п", "П"],
        "h", ["р", "Р"],
        "j", ["о", "О"],
        "k", ["л", "Л"],
        "l", ["д", "Д"],
        "semicolon", ["ж", "Ж"],
        "quote", ["э", "Э"],
        ; Нижний буквенный ряд
        "z", ["я", "Я"],
        "x", ["ч", "Ч"],
        "c", ["с", "С"],
        "v", ["м", "М"],
        "b", ["і", "І"],
        "n", ["т", "Т"],
        "m", ["ь", "Ь"],
        "comma", ["б", "Б"],
        "period", ["ю", "Ю"],
        "slash", [".", ","]
    )
    
    ; === ТУРЕЦКАЯ РАСКЛАДКА (Q) ===
    KeyboardLayouts["tr"] := Map(
        ; Ряд цифр
        "grave", ["`"", "é"],
        "1", ["1", "!"],
        "2", ["2", "'"],
        "3", ["3", "^"],
        "4", ["4", "+"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["*", "?"],
        "equal", ["-", "_"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["ı", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["ğ", "Ğ"],
        "rbracket", ["ü", "Ü"],
        "backslash", [",", ";"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ş", "Ş"],
        "quote", ["i", "İ"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", ["ö", "Ö"],
        "period", ["ç", "Ç"],
        "slash", [".", ":"]
    )
    
    ; === ГРЕЧЕСКАЯ РАСКЛАДКА ===
    KeyboardLayouts["el"] := Map(
        ; Ряд цифр
        "grave", ["``", "~"],
        "1", ["1", "!"],
        "2", ["2", "@"],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "^"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", [";", ":"],
        "w", ["ς", "Σ"],
        "e", ["ε", "Ε"],
        "r", ["ρ", "Ρ"],
        "t", ["τ", "Τ"],
        "y", ["υ", "Υ"],
        "u", ["θ", "Θ"],
        "i", ["ι", "Ι"],
        "o", ["ο", "Ο"],
        "p", ["π", "Π"],
        "lbracket", ["[", "{"],
        "rbracket", ["]", "}"],
        "backslash", ["``", "|"],
        ; Средний буквенный ряд
        "a", ["α", "Α"],
        "s", ["σ", "Σ"],
        "d", ["δ", "Δ"],
        "f", ["φ", "Φ"],
        "g", ["γ", "Γ"],
        "h", ["η", "Η"],
        "j", ["ξ", "Ξ"],
        "k", ["κ", "Κ"],
        "l", ["λ", "Λ"],
        "semicolon", ["΄", "¨"],
        "quote", ["'", "`""],
        ; Нижний буквенный ряд
        "z", ["ζ", "Ζ"],
        "x", ["χ", "Χ"],
        "c", ["ψ", "Ψ"],
        "v", ["ω", "Ω"],
        "b", ["β", "Β"],
        "n", ["ν", "Ν"],
        "m", ["μ", "Μ"],
        "comma", [",", "<"],
        "period", [".", ">"],
        "slash", ["/", "?"]
    )
    
    ; === ЧЕШСКАЯ РАСКЛАДКА (QWERTZ) ===
    KeyboardLayouts["cs"] := Map(
        ; Ряд цифр
        "grave", [";", "°"],
        "1", ["+", "1"],
        "2", ["ě", "2"],
        "3", ["š", "3"],
        "4", ["č", "4"],
        "5", ["ř", "5"],
        "6", ["ž", "6"],
        "7", ["ý", "7"],
        "8", ["á", "8"],
        "9", ["í", "9"],
        "0", ["é", "0"],
        "minus", ["=", "%"],
        "equal", ["´", "ˇ"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["z", "Z"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["ú", "/"],
        "rbracket", [")", "("],
        "backslash", ["¨", "'"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ů", "`""],
        "quote", ["§", "!"],
        ; Нижний буквенный ряд
        "z", ["y", "Y"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", "?"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ВЕНГЕРСКАЯ РАСКЛАДКА (QWERTZ) ===
    KeyboardLayouts["hu"] := Map(
        ; Ряд цифр
        "grave", ["0", "§"],
        "1", ["1", "'"],
        "2", ["2", "`""],
        "3", ["3", "+"],
        "4", ["4", "!"],
        "5", ["5", "%"],
        "6", ["6", "/"],
        "7", ["7", "="],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["ö", "Ö"],
        "minus", ["ü", "Ü"],
        "equal", ["ó", "Ó"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["z", "Z"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["ő", "Ő"],
        "rbracket", ["ú", "Ú"],
        "backslash", ["ű", "Ű"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["é", "É"],
        "quote", ["á", "Á"],
        ; Нижний буквенный ряд
        "z", ["y", "Y"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", "?"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ШВЕДСКАЯ РАСКЛАДКА (QWERTY) ===
    KeyboardLayouts["sv"] := Map(
        ; Ряд цифр
        "grave", ["§", "½"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "¤"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["+", "?"],
        "equal", ["´", "``"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["å", "Å"],
        "rbracket", ["¨", "^"],
        "backslash", ["'", "*"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ö", "Ö"],
        "quote", ["ä", "Ä"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ФИНСКАЯ РАСКЛАДКА (QWERTY) ===
    ; Финская раскладка практически идентична шведской
    KeyboardLayouts["fi"] := Map(
        ; Ряд цифр
        "grave", ["§", "½"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "¤"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["+", "?"],
        "equal", ["´", "``"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["å", "Å"],
        "rbracket", ["¨", "^"],
        "backslash", ["'", "*"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ö", "Ö"],
        "quote", ["ä", "Ä"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === НОРВЕЖСКАЯ РАСКЛАДКА (QWERTY) ===
    KeyboardLayouts["no"] := Map(
        ; Ряд цифр
        "grave", ["|", "§"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "¤"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["+", "?"],
        "equal", ["\", "``"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["å", "Å"],
        "rbracket", ["¨", "^"],
        "backslash", ["'", "*"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ø", "Ø"],
        "quote", ["æ", "Æ"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ДАТСКАЯ РАСКЛАДКА (QWERTY) ===
    KeyboardLayouts["da"] := Map(
        ; Ряд цифр
        "grave", ["½", "§"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "¤"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["+", "?"],
        "equal", ["´", "``"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["å", "Å"],
        "rbracket", ["¨", "^"],
        "backslash", ["'", "*"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["æ", "Æ"],
        "quote", ["ø", "Ø"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === СЛОВАЦКАЯ РАСКЛАДКА (QWERTZ) ===
    KeyboardLayouts["sk"] := Map(
        ; Ряд цифр
        "grave", [";", "°"],
        "1", ["+", "1"],
        "2", ["ľ", "2"],
        "3", ["š", "3"],
        "4", ["č", "4"],
        "5", ["ť", "5"],
        "6", ["ž", "6"],
        "7", ["ý", "7"],
        "8", ["á", "8"],
        "9", ["í", "9"],
        "0", ["é", "0"],
        "minus", ["=", "%"],
        "equal", ["´", "ˇ"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["z", "Z"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["ú", "/"],
        "rbracket", ["ä", "("],
        "backslash", ["ň", ")"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ô", "`""],
        "quote", ["§", "!"],
        ; Нижний буквенный ряд
        "z", ["y", "Y"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", "?"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === СЛОВЕНСКАЯ РАСКЛАДКА (QWERTZ) ===
    KeyboardLayouts["sl"] := Map(
        ; Ряд цифр
        "grave", ["¸", "¨"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["'", "?"],
        "equal", ["+", "*"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["z", "Z"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["š", "Š"],
        "rbracket", ["đ", "Đ"],
        "backslash", ["ž", "Ž"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["č", "Č"],
        "quote", ["ć", "Ć"],
        ; Нижний буквенный ряд
        "z", ["y", "Y"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === ХОРВАТСКАЯ РАСКЛАДКА (QWERTZ) ===
    ; Идентична словенской
    KeyboardLayouts["hr"] := Map(
        ; Ряд цифр
        "grave", ["¸", "¨"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["'", "?"],
        "equal", ["+", "*"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["z", "Z"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["š", "Š"],
        "rbracket", ["đ", "Đ"],
        "backslash", ["ž", "Ž"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["č", "Č"],
        "quote", ["ć", "Ć"],
        ; Нижний буквенный ряд
        "z", ["y", "Y"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === РУМЫНСКАЯ РАСКЛАДКА (Standard) ===
    KeyboardLayouts["ro"] := Map(
        ; Ряд цифр
        "grave", ["]", "["],
        "1", ["1", "!"],
        "2", ["2", "@"],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "^"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["ă", "Ă"],
        "rbracket", ["î", "Î"],
        "backslash", ["â", "Â"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["ș", "Ș"],
        "quote", ["ț", "Ț"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["/", "?"]
    )
    
    ; === ИСЛАНДСКАЯ РАСКЛАДКА (QWERTY) ===
    KeyboardLayouts["is"] := Map(
        ; Ряд цифр
        "grave", ["°", "¨"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["ö", "Ö"],
        "equal", ["-", "_"],
        ; Верхний буквенный ряд
        "q", ["q", "Q"],
        "w", ["w", "W"],
        "e", ["e", "E"],
        "r", ["r", "R"],
        "t", ["t", "T"],
        "y", ["y", "Y"],
        "u", ["u", "U"],
        "i", ["i", "I"],
        "o", ["o", "O"],
        "p", ["p", "P"],
        "lbracket", ["ð", "Ð"],
        "rbracket", ["'", "?"],
        "backslash", ["+", "*"],
        ; Средний буквенный ряд
        "a", ["a", "A"],
        "s", ["s", "S"],
        "d", ["d", "D"],
        "f", ["f", "F"],
        "g", ["g", "G"],
        "h", ["h", "H"],
        "j", ["j", "J"],
        "k", ["k", "K"],
        "l", ["l", "L"],
        "semicolon", ["æ", "Æ"],
        "quote", ["´", "``"],
        ; Нижний буквенный ряд
        "z", ["z", "Z"],
        "x", ["x", "X"],
        "c", ["c", "C"],
        "v", ["v", "V"],
        "b", ["b", "B"],
        "n", ["n", "N"],
        "m", ["m", "M"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["þ", "Þ"]
    )
    
    ; === КАЗАХСКАЯ РАСКЛАДКА (Кириллица) ===
    KeyboardLayouts["kk"] := Map(
        ; Ряд цифр
        "grave", ["(", ")"],
        "1", ["`"", "!"],
        "2", ["ә", "Ә"],
        "3", ["і", "І"],
        "4", ["ң", "Ң"],
        "5", ["ғ", "Ғ"],
        "6", [",", ";"],
        "7", [".", ":"],
        "8", ["ү", "Ү"],
        "9", ["ұ", "Ұ"],
        "0", ["қ", "Қ"],
        "minus", ["ө", "Ө"],
        "equal", ["һ", "Һ"],
        ; Верхний буквенный ряд
        "q", ["й", "Й"],
        "w", ["ц", "Ц"],
        "e", ["у", "У"],
        "r", ["к", "К"],
        "t", ["е", "Е"],
        "y", ["н", "Н"],
        "u", ["г", "Г"],
        "i", ["ш", "Ш"],
        "o", ["щ", "Щ"],
        "p", ["з", "З"],
        "lbracket", ["х", "Х"],
        "rbracket", ["ъ", "Ъ"],
        "backslash", ["\", "/"],
        ; Средний буквенный ряд
        "a", ["ф", "Ф"],
        "s", ["ы", "Ы"],
        "d", ["в", "В"],
        "f", ["а", "А"],
        "g", ["п", "П"],
        "h", ["р", "Р"],
        "j", ["о", "О"],
        "k", ["л", "Л"],
        "l", ["д", "Д"],
        "semicolon", ["ж", "Ж"],
        "quote", ["э", "Э"],
        ; Нижний буквенный ряд
        "z", ["я", "Я"],
        "x", ["ч", "Ч"],
        "c", ["с", "С"],
        "v", ["м", "М"],
        "b", ["и", "И"],
        "n", ["т", "Т"],
        "m", ["ь", "Ь"],
        "comma", ["б", "Б"],
        "period", ["ю", "Ю"],
        "slash", ["№", "?"]
    )
    
    ; === БОЛГАРСКАЯ РАСКЛАДКА (Фонетическая) ===
    KeyboardLayouts["bg"] := Map(
        ; Ряд цифр
        "grave", ["ч", "Ч"],
        "1", ["1", "!"],
        "2", ["2", "@"],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "^"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["я", "Я"],
        "w", ["в", "В"],
        "e", ["е", "Е"],
        "r", ["р", "Р"],
        "t", ["т", "Т"],
        "y", ["ъ", "Ъ"],
        "u", ["у", "У"],
        "i", ["и", "И"],
        "o", ["о", "О"],
        "p", ["п", "П"],
        "lbracket", ["ш", "Ш"],
        "rbracket", ["щ", "Щ"],
        "backslash", ["ю", "Ю"],
        ; Средний буквенный ряд
        "a", ["а", "А"],
        "s", ["с", "С"],
        "d", ["д", "Д"],
        "f", ["ф", "Ф"],
        "g", ["г", "Г"],
        "h", ["х", "Х"],
        "j", ["й", "Й"],
        "k", ["к", "К"],
        "l", ["л", "Л"],
        "semicolon", [";", ":"],
        "quote", ["'", "`""],
        ; Нижний буквенный ряд
        "z", ["з", "З"],
        "x", ["ь", "Ь"],
        "c", ["ц", "Ц"],
        "v", ["ж", "Ж"],
        "b", ["б", "Б"],
        "n", ["н", "Н"],
        "m", ["м", "М"],
        "comma", [",", "<"],
        "period", [".", ">"],
        "slash", ["/", "?"]
    )
    
    ; === СЕРБСКАЯ РАСКЛАДКА (Кириллица) ===
    KeyboardLayouts["sr"] := Map(
        ; Ряд цифр
        "grave", ["``", "~"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["'", "?"],
        "equal", ["+", "*"],
        ; Верхний буквенный ряд
        "q", ["љ", "Љ"],
        "w", ["њ", "Њ"],
        "e", ["е", "Е"],
        "r", ["р", "Р"],
        "t", ["т", "Т"],
        "y", ["з", "З"],
        "u", ["у", "У"],
        "i", ["и", "И"],
        "o", ["о", "О"],
        "p", ["п", "П"],
        "lbracket", ["ш", "Ш"],
        "rbracket", ["ђ", "Ђ"],
        "backslash", ["ж", "Ж"],
        ; Средний буквенный ряд
        "a", ["а", "А"],
        "s", ["с", "С"],
        "d", ["д", "Д"],
        "f", ["ф", "Ф"],
        "g", ["г", "Г"],
        "h", ["х", "Х"],
        "j", ["ј", "Ј"],
        "k", ["к", "К"],
        "l", ["л", "Л"],
        "semicolon", ["ч", "Ч"],
        "quote", ["ћ", "Ћ"],
        ; Нижний буквенный ряд
        "z", ["ѕ", "Ѕ"],
        "x", ["џ", "Џ"],
        "c", ["ц", "Ц"],
        "v", ["в", "В"],
        "b", ["б", "Б"],
        "n", ["н", "Н"],
        "m", ["м", "М"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === МАКЕДОНСКАЯ РАСКЛАДКА (Кириллица) ===
    KeyboardLayouts["mk"] := Map(
        ; Ряд цифр
        "grave", ["``", "~"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "&"],
        "7", ["7", "/"],
        "8", ["8", "("],
        "9", ["9", ")"],
        "0", ["0", "="],
        "minus", ["'", "?"],
        "equal", ["+", "*"],
        ; Верхний буквенный ряд
        "q", ["љ", "Љ"],
        "w", ["њ", "Њ"],
        "e", ["е", "Е"],
        "r", ["р", "Р"],
        "t", ["т", "Т"],
        "y", ["ѕ", "Ѕ"],
        "u", ["у", "У"],
        "i", ["и", "И"],
        "o", ["о", "О"],
        "p", ["п", "П"],
        "lbracket", ["ш", "Ш"],
        "rbracket", ["ѓ", "Ѓ"],
        "backslash", ["ж", "Ж"],
        ; Средний буквенный ряд
        "a", ["а", "А"],
        "s", ["с", "С"],
        "d", ["д", "Д"],
        "f", ["ф", "Ф"],
        "g", ["г", "Г"],
        "h", ["х", "Х"],
        "j", ["ј", "Ј"],
        "k", ["к", "К"],
        "l", ["л", "Л"],
        "semicolon", ["ч", "Ч"],
        "quote", ["ќ", "Ќ"],
        ; Нижний буквенный ряд
        "z", ["з", "З"],
        "x", ["џ", "Џ"],
        "c", ["ц", "Ц"],
        "v", ["в", "В"],
        "b", ["б", "Б"],
        "n", ["н", "Н"],
        "m", ["м", "М"],
        "comma", [",", ";"],
        "period", [".", ":"],
        "slash", ["-", "_"]
    )
    
    ; === КИРГИЗСКАЯ РАСКЛАДКА (Кириллица) ===
    KeyboardLayouts["ky"] := Map(
        ; Ряд цифр
        "grave", ["ё", "Ё"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "№"],
        "4", ["4", ";"],
        "5", ["5", "%"],
        "6", ["6", ":"],
        "7", ["7", "?"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["ө", "Ө"],
        "equal", ["ң", "Ң"],
        ; Верхний буквенный ряд
        "q", ["й", "Й"],
        "w", ["ц", "Ц"],
        "e", ["у", "У"],
        "r", ["к", "К"],
        "t", ["е", "Е"],
        "y", ["н", "Н"],
        "u", ["г", "Г"],
        "i", ["ш", "Ш"],
        "o", ["щ", "Щ"],
        "p", ["з", "З"],
        "lbracket", ["х", "Х"],
        "rbracket", ["ъ", "Ъ"],
        "backslash", ["\", "/"],
        ; Средний буквенный ряд
        "a", ["ф", "Ф"],
        "s", ["ы", "Ы"],
        "d", ["в", "В"],
        "f", ["а", "А"],
        "g", ["п", "П"],
        "h", ["р", "Р"],
        "j", ["о", "О"],
        "k", ["л", "Л"],
        "l", ["д", "Д"],
        "semicolon", ["ж", "Ж"],
        "quote", ["э", "Э"],
        ; Нижний буквенный ряд
        "z", ["я", "Я"],
        "x", ["ч", "Ч"],
        "c", ["с", "С"],
        "v", ["м", "М"],
        "b", ["и", "И"],
        "n", ["т", "Т"],
        "m", ["ь", "Ь"],
        "comma", ["б", "Б"],
        "period", ["ю", "Ю"],
        "slash", ["ү", "Ү"]
    )
    
    ; === ТАДЖИКСКАЯ РАСКЛАДКА (Кириллица) ===
    KeyboardLayouts["tg"] := Map(
        ; Ряд цифр
        "grave", ["ё", "Ё"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "№"],
        "4", ["4", ";"],
        "5", ["5", "%"],
        "6", ["6", ":"],
        "7", ["7", "?"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["ғ", "Ғ"],
        "equal", ["ҷ", "Ҷ"],
        ; Верхний буквенный ряд
        "q", ["й", "Й"],
        "w", ["ц", "Ц"],
        "e", ["у", "У"],
        "r", ["к", "К"],
        "t", ["е", "Е"],
        "y", ["н", "Н"],
        "u", ["г", "Г"],
        "i", ["ш", "Ш"],
        "o", ["ҳ", "Ҳ"],
        "p", ["з", "З"],
        "lbracket", ["х", "Х"],
        "rbracket", ["ъ", "Ъ"],
        "backslash", ["\", "/"],
        ; Средний буквенный ряд
        "a", ["ф", "Ф"],
        "s", ["қ", "Қ"],
        "d", ["в", "В"],
        "f", ["а", "А"],
        "g", ["п", "П"],
        "h", ["р", "Р"],
        "j", ["о", "О"],
        "k", ["л", "Л"],
        "l", ["д", "Д"],
        "semicolon", ["ж", "Ж"],
        "quote", ["э", "Э"],
        ; Нижний буквенный ряд
        "z", ["я", "Я"],
        "x", ["ч", "Ч"],
        "c", ["с", "С"],
        "v", ["м", "М"],
        "b", ["и", "И"],
        "n", ["т", "Т"],
        "m", ["ӣ", "Ӣ"],
        "comma", ["б", "Б"],
        "period", ["ю", "Ю"],
        "slash", ["ӯ", "Ӯ"]
    )
    
    ; === УЗБЕКСКАЯ РАСКЛАДКА (Кириллица) ===
    KeyboardLayouts["uz"] := Map(
        ; Ряд цифр
        "grave", ["ё", "Ё"],
        "1", ["1", "!"],
        "2", ["2", "`""],
        "3", ["3", "№"],
        "4", ["4", ";"],
        "5", ["5", "%"],
        "6", ["6", ":"],
        "7", ["7", "?"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["ғ", "Ғ"],
        "equal", ["ҳ", "Ҳ"],
        ; Верхний буквенный ряд
        "q", ["й", "Й"],
        "w", ["ц", "Ц"],
        "e", ["у", "У"],
        "r", ["к", "К"],
        "t", ["е", "Е"],
        "y", ["н", "Н"],
        "u", ["г", "Г"],
        "i", ["ш", "Ш"],
        "o", ["ў", "Ў"],
        "p", ["з", "З"],
        "lbracket", ["х", "Х"],
        "rbracket", ["ъ", "Ъ"],
        "backslash", ["\", "/"],
        ; Средний буквенный ряд
        "a", ["ф", "Ф"],
        "s", ["қ", "Қ"],
        "d", ["в", "В"],
        "f", ["а", "А"],
        "g", ["п", "П"],
        "h", ["р", "Р"],
        "j", ["о", "О"],
        "k", ["л", "Л"],
        "l", ["д", "Д"],
        "semicolon", ["ж", "Ж"],
        "quote", ["э", "Э"],
        ; Нижний буквенный ряд
        "z", ["я", "Я"],
        "x", ["ч", "Ч"],
        "c", ["с", "С"],
        "v", ["м", "М"],
        "b", ["и", "И"],
        "n", ["т", "Т"],
        "m", ["ь", "Ь"],
        "comma", ["б", "Б"],
        "period", ["ю", "Ю"],
        "slash", [".", ","]
    )
    
    ; === АРАБСКАЯ РАСКЛАДКА ===
    KeyboardLayouts["ar"] := Map(
        ; Ряд цифр
        "grave", ["ذ", "ّ"],
        "1", ["١", "!"],
        "2", ["٢", "@"],
        "3", ["٣", "#"],
        "4", ["٤", "$"],
        "5", ["٥", "%"],
        "6", ["٦", "^"],
        "7", ["٧", "&"],
        "8", ["٨", "*"],
        "9", ["٩", "("],
        "0", ["٠", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["ض", "َ"],
        "w", ["ص", "ً"],
        "e", ["ث", "ُ"],
        "r", ["ق", "ٌ"],
        "t", ["ف", "لإ"],
        "y", ["غ", "إ"],
        "u", ["ع", "'"],
        "i", ["ه", "÷"],
        "o", ["خ", "×"],
        "p", ["ح", "؛"],
        "lbracket", ["ج", "<"],
        "rbracket", ["د", ">"],
        "backslash", ["\", "|"],
        ; Средний буквенный ряд
        "a", ["ش", "ِ"],
        "s", ["س", "ٍ"],
        "d", ["ي", "]"],
        "f", ["ب", "["],
        "g", ["ل", "لأ"],
        "h", ["ا", "أ"],
        "j", ["ت", "ـ"],
        "k", ["ن", "،"],
        "l", ["م", "/"],
        "semicolon", ["ك", ":"],
        "quote", ["ط", "`""],
        ; Нижний буквенный ряд
        "z", ["ئ", "~"],
        "x", ["ء", "ْ"],
        "c", ["ؤ", "}"],
        "v", ["ر", "{"],
        "b", ["لا", "لآ"],
        "n", ["ى", "آ"],
        "m", ["ة", "'"],
        "comma", ["و", ","],
        "period", ["ز", "."],
        "slash", ["ظ", "؟"]
    )
    
    ; === ИВРИТ РАСКЛАДКА ===
    KeyboardLayouts["he"] := Map(
        ; Ряд цифр
        "grave", [";", "~"],
        "1", ["1", "!"],
        "2", ["2", "@"],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "^"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["/", "Q"],
        "w", ["'", "W"],
        "e", ["ק", "E"],
        "r", ["ר", "R"],
        "t", ["א", "T"],
        "y", ["ט", "Y"],
        "u", ["ו", "U"],
        "i", ["ן", "I"],
        "o", ["ם", "O"],
        "p", ["פ", "P"],
        "lbracket", ["[", "{"],
        "rbracket", ["]", "}"],
        "backslash", ["\", "|"],
        ; Средний буквенный ряд
        "a", ["ש", "A"],
        "s", ["ד", "S"],
        "d", ["ג", "D"],
        "f", ["כ", "F"],
        "g", ["ע", "G"],
        "h", ["י", "H"],
        "j", ["ח", "J"],
        "k", ["ל", "K"],
        "l", ["ך", "L"],
        "semicolon", ["ף", ":"],
        "quote", [",", "`""],
        ; Нижний буквенный ряд
        "z", ["ז", "Z"],
        "x", ["ס", "X"],
        "c", ["ב", "C"],
        "v", ["ה", "V"],
        "b", ["נ", "B"],
        "n", ["מ", "N"],
        "m", ["צ", "M"],
        "comma", ["ת", "<"],
        "period", ["ץ", ">"],
        "slash", [".", "?"]
    )
    
    ; === ПЕРСИДСКАЯ РАСКЛАДКА (Farsi) ===
    KeyboardLayouts["fa"] := Map(
        ; Ряд цифр
        "grave", ["پ", "~"],
        "1", ["۱", "!"],
        "2", ["۲", "@"],
        "3", ["۳", "#"],
        "4", ["۴", "$"],
        "5", ["۵", "%"],
        "6", ["۶", "^"],
        "7", ["۷", "&"],
        "8", ["۸", "*"],
        "9", ["۹", "("],
        "0", ["۰", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["ض", "ْ"],
        "w", ["ص", "ٌ"],
        "e", ["ث", "ٍ"],
        "r", ["ق", "ً"],
        "t", ["ف", "ُ"],
        "y", ["غ", "ِ"],
        "u", ["ع", "َ"],
        "i", ["ه", "ّ"],
        "o", ["خ", "["],
        "p", ["ح", "]"],
        "lbracket", ["ج", "{"],
        "rbracket", ["چ", "}"],
        "backslash", ["\", "|"],
        ; Средний буквенный ряд
        "a", ["ش", "ؤ"],
        "s", ["س", "ئ"],
        "d", ["ی", "ي"],
        "f", ["ب", "إ"],
        "g", ["ل", "أ"],
        "h", ["ا", "آ"],
        "j", ["ت", "ة"],
        "k", ["ن", "»"],
        "l", ["م", "«"],
        "semicolon", ["ک", ":"],
        "quote", ["گ", "؛"],
        ; Нижний буквенный ряд
        "z", ["ظ", "ط"],
        "x", ["ز", "ژ"],
        "c", ["ر", "ذ"],
        "v", ["ذ", "د"],
        "b", ["د", "ء"],
        "n", ["پ", "و"],
        "m", ["و", "."],
        "comma", [".", "،"],
        "period", ["/", "؟"],
        "slash", ["؟", "÷"]
    )
    
    ; === ГРУЗИНСКАЯ РАСКЛАДКА ===
    KeyboardLayouts["ka"] := Map(
        ; Ряд цифр
        "grave", ["„", Chr(0x201C)],
        "1", ["1", "!"],
        "2", ["2", "@"],
        "3", ["3", "#"],
        "4", ["4", "$"],
        "5", ["5", "%"],
        "6", ["6", "^"],
        "7", ["7", "&"],
        "8", ["8", "*"],
        "9", ["9", "("],
        "0", ["0", ")"],
        "minus", ["-", "_"],
        "equal", ["=", "+"],
        ; Верхний буквенный ряд
        "q", ["ქ", "Q"],
        "w", ["წ", "ჭ"],
        "e", ["ე", "E"],
        "r", ["რ", "ღ"],
        "t", ["ტ", "თ"],
        "y", ["ყ", "Y"],
        "u", ["უ", "U"],
        "i", ["ი", "I"],
        "o", ["ო", "O"],
        "p", ["პ", "P"],
        "lbracket", ["[", "{"],
        "rbracket", ["]", "}"],
        "backslash", ["\", "|"],
        ; Средний буквენный ряд
        "a", ["ა", "A"],
        "s", ["ს", "შ"],
        "d", ["დ", "D"],
        "f", ["ფ", "F"],
        "g", ["გ", "G"],
        "h", ["ჰ", "H"],
        "j", ["ჯ", "ჟ"],
        "k", ["კ", "K"],
        "l", ["ლ", "L"],
        "semicolon", [";", ":"],
        "quote", ["'", "`""],
        ; Нижний буквенный ряд
        "z", ["ზ", "ძ"],
        "x", ["ხ", "X"],
        "c", ["ც", "ჩ"],
        "v", ["ვ", "V"],
        "b", ["ბ", "B"],
        "n", ["ნ", "N"],
        "m", ["მ", "M"],
        "comma", [",", "<"],
        "period", [".", ">"],
        "slash", ["/", "?"]
    )
    
}

; ============================================================
; СИСТЕМНЫЕ РАСКЛАДКИ
; ============================================================

; Получить список установленных раскладок через Windows API
GetSystemKeyboardLayouts() {
    global LayoutInfo, KeyboardLayouts
    
    layouts := []
    
    ; Получить количество раскладок
    ; UINT GetKeyboardLayoutList(int nBuff, HKL *lpList)
    count := DllCall("GetKeyboardLayoutList", "Int", 0, "Ptr", 0, "UInt")
    
    if count = 0 {
        return layouts
    }
    
    ; Выделить буфер для HKL (каждый HKL = 8 байт на x64, 4 байта на x86)
    ptrSize := A_PtrSize
    bufSize := count * ptrSize
    buf := Buffer(bufSize, 0)
    
    ; Получить список HKL
    actualCount := DllCall("GetKeyboardLayoutList", "Int", count, "Ptr", buf.Ptr, "UInt")
    
    ; Обработать каждый HKL
    Loop actualCount {
        offset := (A_Index - 1) * ptrSize
        hkl := NumGet(buf, offset, "Ptr")
        
        ; LANGID - это младшие 16 бит HKL
        langId := hkl & 0xFFFF
        
        ; Проверить, есть ли эта раскладка в нашей базе
        if LayoutInfo.Has(langId) {
            info := LayoutInfo[langId]
            layoutCode := info.code
            
            ; Проверить, есть ли позиционная раскладка для этого языка
            ; Если нет точного совпадения, попробовать базовый код (например, "en" из "en-gb")
            if !KeyboardLayouts.Has(layoutCode) {
                baseCode := RegExReplace(layoutCode, "-.*$", "")
                if KeyboardLayouts.Has(baseCode) {
                    layoutCode := baseCode
                } else {
                    ; Раскладка не поддерживается - пропустить
                    continue
                }
            }
            
            layouts.Push({
                hkl: hkl,
                langId: langId,
                code: layoutCode,
                name: info.name,
                category: info.category
            })
        }
    }
    
    return layouts
}

; Получить код раскладки по LANGID
GetLayoutCodeByLangId(langId) {
    global LayoutInfo
    
    if LayoutInfo.Has(langId) {
        return LayoutInfo[langId].code
    }
    return ""
}

; Проверить, поддерживается ли раскладка (есть позиционный маппинг)
IsLayoutSupported(code) {
    global KeyboardLayouts
    
    if KeyboardLayouts.Has(code) {
        return true
    }
    
    ; Попробовать базовый код
    baseCode := RegExReplace(code, "-.*$", "")
    return KeyboardLayouts.Has(baseCode)
}

; ============================================================
; ИНИЦИАЛИЗАЦИЯ
; ============================================================

Init()

Init() {
    global InstalledLayouts
    
    ; Создать директорию настроек если не существует
    if !DirExist(SettingsDir)
        DirCreate(SettingsDir)
    
    ; Загрузить настройки
    LoadSettings()
    
    ; Определить установленные раскладки
    InstalledLayouts := GetSystemKeyboardLayouts()
    
    ; Предупредить если нет поддерживаемых раскладок
    if InstalledLayouts.Length = 0 {
        MsgBox(GetText("no_layouts_warning"), AppName, "Icon!")
    }
    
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
    global AboutGui, InstalledLayouts
    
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
    
    ; Информация о раскладках
    AboutGui.Add("Text", "w300 y+10", GetText("about_layouts"))
    layoutNames := GetInstalledLayoutNames()
    AboutGui.SetFont("s9")
    AboutGui.Add("Text", "w300 y+5", layoutNames)
    AboutGui.SetFont("s10")
    
    ; Разделитель
    AboutGui.Add("Text", "w300 y+10 0x10")  ; SS_ETCHEDHORZ
    
    ; Ссылки
    AboutGui.Add("Link", "Center w300 y+10", '<a href="https://github.com/beatlejute/Fliper/releases">' . GetText("about_releases") . '</a>')
    AboutGui.Add("Link", "Center w300 y+5", '<a href="https://github.com/beatlejute/Fliper">' . GetText("about_help") . '</a>')
    AboutGui.Add("Link", "Center w300 y+5", '<a href="https://github.com/beatlejute/Fliper/issues">' . GetText("about_feedback") . '</a>')
    
    ; Кнопка закрытия
    AboutGui.Add("Button", "w100 y+20 Default", GetText("close_btn")).OnEvent("Click", CloseAboutGui)
    
    AboutGui.OnEvent("Close", CloseAboutGui)
    AboutGui.Show()
}

; Получить список имён установленных раскладок для отображения
GetInstalledLayoutNames() {
    global InstalledLayouts
    
    if InstalledLayouts.Length = 0 {
        return GetText("about_no_layouts")
    }
    
    names := []
    for layout in InstalledLayouts {
        names.Push(layout.name)
    }
    
    return "• " . StrJoin(names, "`n• ")
}

; Вспомогательная функция для объединения строк
StrJoin(arr, sep) {
    result := ""
    for i, item in arr {
        if i > 1 {
            result .= sep
        }
        result .= item
    }
    return result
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
    global SettingsGui, CurrentHotkey, CurrentLanguage, AvailableLanguages
    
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
    
    ; Язык интерфейса - динамический список всех доступных языков
    SettingsGui.Add("Text", "y+15", GetText("language_label"))
    
    ; Получить список доступных языков
    AvailableLanguages := GetAvailableLanguages()
    langNames := []
    currentLangIndex := 1
    
    for i, langCode in AvailableLanguages {
        langNames.Push(GetText("lang_" . langCode))
        if langCode = CurrentLanguage
            currentLangIndex := i
    }
    
    langDropdown := SettingsGui.Add("DropDownList", "vNewLanguage w200", langNames)
    langDropdown.Value := currentLangIndex
    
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

; Получить список доступных языков интерфейса
GetAvailableLanguages() {
    global Translations
    
    ; Порядок языков в списке (сначала основные, потом по алфавиту)
    orderedLangs := ["en", "ru", "de", "fr", "es", "pt", "it", "nl", "pl", "tr", "uk", "zh", "ja", "cs", "sk", "sl", "hu", "ro", "hr", "fi", "sv", "no", "da", "is"]
    result := []
    
    for lang in orderedLangs {
        if Translations.Has(lang)
            result.Push(lang)
    }
    
    return result
}

SaveSettingsGui(*) {
    global SettingsGui, CurrentHotkey, CurrentLanguage, AvailableLanguages
    
    ; Получить значения из GUI
    newHotkey := SettingsGui["NewHotkey"].Value
    newLanguageIndex := SettingsGui["NewLanguage"].Value
    autorunEnabled := SettingsGui["AutorunEnabled"].Value
    
    ; Преобразовать индекс языка в код используя массив доступных языков
    newLanguage := AvailableLanguages[newLanguageIndex]
    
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
    
    ; Определить исходную и целевую раскладки и преобразовать
    layoutInfo := DetectSourceLayout(selectedText)
    
    ; Проверить что раскладки определены
    if layoutInfo.sourceCode = "" || layoutInfo.targetCode = "" {
        A_Clipboard := savedClipboard
        return
    }
    
    ; Конвертировать текст
    convertedText := ConvertTextDynamic(selectedText, layoutInfo.sourceCode, layoutInfo.targetCode)
    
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
; ОПРЕДЕЛЕНИЕ НАПРАВЛЕНИЯ (РАСШИРЕННОЕ)
; ============================================================

; Определить категорию символа по Unicode диапазонам
GetCharCategory(charCode) {
    global CharRanges
    
    for category, ranges in CharRanges {
        for range in ranges {
            if charCode >= range[1] && charCode <= range[2] {
                return category
            }
        }
    }
    return "other"
}

; Подсчитать количество символов каждой категории в тексте
CountCharCategories(text) {
    counts := Map()
    
    Loop Parse, text {
        charCode := Ord(A_LoopField)
        category := GetCharCategory(charCode)
        
        if !counts.Has(category) {
            counts[category] := 0
        }
        counts[category]++
    }
    
    return counts
}

; Определить исходную раскладку по содержимому текста
; Возвращает объект {sourceCode, targetCode, sourceCategory, targetCategory}
; Если раскладки не определены - возвращает пустые значения
DetectSourceLayout(text) {
    global InstalledLayouts
    
    ; Если нет установленных раскладок - вернуть пустой результат
    if InstalledLayouts.Length = 0 {
        return {sourceCode: "", targetCode: "", sourceCategory: "", targetCategory: ""}
    }
    
    ; Подсчитать категории символов
    categoryCounts := CountCharCategories(text)
    
    ; Найти доминирующую категорию (не считая "other")
    maxCategory := ""
    maxCount := 0
    
    for category, count in categoryCounts {
        if category != "other" && count > maxCount {
            maxCount := count
            maxCategory := category
        }
    }
    
    ; Если текст состоит только из нейтральных символов - использовать первые две установленные раскладки
    if maxCategory = "" {
        if InstalledLayouts.Length >= 2 {
            return {
                sourceCode: InstalledLayouts[1].code,
                targetCode: InstalledLayouts[2].code,
                sourceCategory: InstalledLayouts[1].category,
                targetCategory: InstalledLayouts[2].category
            }
        } else {
            ; Только одна раскладка - конвертация невозможна
            return {sourceCode: "", targetCode: "", sourceCategory: "", targetCategory: ""}
        }
    }
    
    ; Найти установленную раскладку с этой категорией (исходная)
    sourceLayout := ""
    for layout in InstalledLayouts {
        if layout.category = maxCategory {
            sourceLayout := layout
            break
        }
    }
    
    ; Если не нашли раскладку нужной категории - конвертация невозможна
    if !sourceLayout {
        return {sourceCode: "", targetCode: "", sourceCategory: "", targetCategory: ""}
    }
    
    ; Найти целевую раскладку
    targetLayout := ""
    
    ; Логика выбора целевой раскладки:
    ; - Приоритет: раскладка ДРУГОЙ категории
    ; - Если все раскладки одной категории: любая другая раскладка
    
    if InstalledLayouts.Length >= 2 {
        ; Сначала ищем раскладку другой категории
        for layout in InstalledLayouts {
            if layout.code != sourceLayout.code && layout.category != sourceLayout.category {
                targetLayout := layout
                break
            }
        }
        
        ; Если не нашли другую категорию - берём любую другую раскладку
        if !targetLayout {
            for layout in InstalledLayouts {
                if layout.code != sourceLayout.code {
                    targetLayout := layout
                    break
                }
            }
        }
    }
    
    ; Если целевая раскладка не найдена - конвертация невозможна
    if !targetLayout {
        return {sourceCode: "", targetCode: "", sourceCategory: "", targetCategory: ""}
    }
    
    return {
        sourceCode: sourceLayout.code,
        targetCode: targetLayout.code,
        sourceCategory: sourceLayout.category,
        targetCategory: targetLayout.category
    }
}

; ============================================================
; КОНВЕРТЕР ТЕКСТА (ДИНАМИЧЕСКИЙ)
; ============================================================

; Кэш таблиц преобразования для оптимизации
global ConversionMapCache := Map()

; Построить таблицу преобразования из одной раскладки в другую
BuildConversionMap(sourceCode, targetCode) {
    global KeyboardLayouts, ConversionMapCache
    
    ; Ключ кэша
    cacheKey := sourceCode . "_to_" . targetCode
    
    ; Проверить кэш
    if ConversionMapCache.Has(cacheKey) {
        return ConversionMapCache[cacheKey]
    }
    
    ; Получить раскладки
    if !KeyboardLayouts.Has(sourceCode) || !KeyboardLayouts.Has(targetCode) {
        return Map()
    }
    
    sourceLayout := KeyboardLayouts[sourceCode]
    targetLayout := KeyboardLayouts[targetCode]
    
    ; Построить таблицу символ → символ
    conversionMap := Map()
    
    for keyPos, sourceChars in sourceLayout {
        ; Проверить что позиция существует в целевой раскладке
        if targetLayout.Has(keyPos) {
            targetChars := targetLayout[keyPos]
            
            ; Без Shift
            if sourceChars[1] != "" && targetChars[1] != "" {
                conversionMap[sourceChars[1]] := targetChars[1]
            }
            
            ; С Shift
            if sourceChars[2] != "" && targetChars[2] != "" {
                conversionMap[sourceChars[2]] := targetChars[2]
            }
        }
    }
    
    ; Сохранить в кэш
    ConversionMapCache[cacheKey] := conversionMap
    
    return conversionMap
}

; Новая универсальная функция конвертации
ConvertTextDynamic(text, sourceCode, targetCode) {
    ; Построить таблицу преобразования
    charMap := BuildConversionMap(sourceCode, targetCode)
    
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
