# ModernHUD — исходники

Клиентский интерфейс Killing Floor с поддержкой Sunrise. Здесь код UnrealScript, графика и настройки для правки и пересборки. В `ModernHUD/` находится основной HUD, а в `ModernHUDSR/`, `ModernHUDSB/` и `ModernHUDM/` — адаптеры серверных данных и сообщений.

## Где редактировать

| Что меняем | Код и ресурсы |
| --- | --- |
| «Сетевая игра» и список серверов | `ModernHUD/Classes/MHSettingsLook.uc` — раскладка `BrowserLayout`, строки `DrawServerRow`, карточка `DrawSelServer`, игроки и правила. `MHRulesListBox.uc` — подключение списка правил. Фон `ModernHUD/Textures/MHBrowserBg.tga`, иконки вкладок `BRIco*.tga`. Общие рамки, кнопки и шапки таблиц лежат в `resources/textures/InterfaceArt_tex/` и `resources/textures/KF_InterfaceArt_tex/`. |
| Настройки и переключатели | `MHSettingsLook.uc`, `MHDetailToggle.uc`, `MHHudTab1.uc`, `MHCrosshair.uc`. Иконки вкладок `STIco*.tga`. Значения профиля в `config/`. |
| Боевые панели, оружие и боеприпасы | `MHOverlay.uc`, `MHAmmoData.uc`, `MHNativeHUD.uc`. Графика `Ico*.tga` и панели в `ModernHUD/Textures/`. Замены штатных атласов в `resources/textures/KillingFloorHUD/` и `resources/textures/KillingFloor2HUD/`. |
| Перки | `MHPerkArt.uc`, `ModernHUD/Textures/MHP_*.tga`, мастер-лист и палитры в `ModernHUD/perk_source/`. Варианты для внешних окон Sunrise находятся в `resources/textures/Masters_perk_T*/`. |
| Колесо оружия и цвета интерфейса | `MHWheelArt.uc`, `MHAccent.uc`, `MHAccentTex.uc`, папки `ModernHUD/Textures/Wheel/` и `ModernHUD/Textures/Acc/`. |
| Лобби, таблица счёта и торговец | `MHLobbyLook.uc`, `MHScoreLook.uc`, `MHShopLook.uc`. Общая графика — в атласах интерфейса. |
| Главное меню | `MHMainLook.uc`, логотип и кнопки `MM*.tga`, фон `MHMenuBg.tga`. Мастер-файл фона рядом с мастером фона браузера в `ModernHUD/menu_source/`. |
| Русские подписи и шрифт | Строки `.rus` и таблицы глифов в `resources/index.json`. Атласы `resources/textures/ROFonts_Rus/`, шрифт Play и его лицензия в `fonts/Play/`. |

Все классы в таблице находятся в `ModernHUD/Classes/`. В `resources/texture-imports.json` можно найти класс и файл по имени текстуры, которое используется в UnrealScript.

## Как изменить картинку

- Для текстуры внутри ModernHUD замените нужную TGA в `ModernHUD/Textures/` с сохранением имени, размеров и альфа-канала. Если добавляете отдельную текстуру, добавьте её импорт `#exec` и ссылку в соответствующий класс.
- Для текстуры общего игрового пакета редактируйте DDS из `resources/textures/`, сохраняя исходные размеры, формат и mip-уровни. Можно положить рядом PNG с тем же именем и размерами. При сборке PNG получит приоритет, а `texconv` подготовит mip-уровни. Один файл DDS может использоваться в нескольких слотах. Эти связи видны в `resources/index.json`.
- В `resources/index.json` также лежат точечные правки подписей, шрифтовых метрик, стилей и расположения элементов игровых пакетов. Порядок чисел в записи глифа — `StartU`, `StartV`, `USize`, `VSize`, `TextureIndex`.

## Сборка

Выполняйте команды из этой папки. Для UnrealScript нужен Python и `UCC.exe` из вашей установки KF. Четыре каталога `*Stub` используются при компиляции адаптеров. В выходную папку попадают только модули ModernHUD.

```powershell
python tools/mh_compile_offline.py --game 'D:\Games\KillingFloor' --out '.\out-code'
```

Скрипт читает `System/Default.ini` как шаблон и дописывает `EditPackages` в отдельную копию `MHBuild.ini`. Игровой `Default.ini` для подключения HUD редактировать не нужно.

Для пересборки замен игровых ресурсов нужны Python с Pillow и оригинальные пакеты из своей копии игры. Скрипт берёт изображения и изменения из каталога `resources/`.

```powershell
python tools/mh_build_resources.py --game 'D:\Games\KillingFloor' --out '.\out-resources'
```

Если редактируете PNG, добавьте `--texconv 'D:\Tools\texconv.exe'`. Для ресурсов из Sunrise добавьте `--sunrise-cache 'D:\Games\KillingFloor\Cache'`. Источник `Masters_perk_T.utx` с обычным именем можно указать через `--sunrise-packages`.

## Подключение в тестовой копии игры

Скопируйте четыре `.u` из `out-code/` и `config/ModernHUD.ini` в `System/`. Из `out-resources/` перенесите подготовленные файлы по их путям `System/`, `Textures/` и, если собрали ресурсы Sunrise, `Cache/`.

В `System/KillingFloor.ini` задайте следующие ключи в существующих секциях. `Language=rus` включает русские подписи и русский атлас шрифта.

```ini
[Engine.Engine]
Language=rus

[Engine.GameEngine]
MainMenuClass=ModernHUD.MHMainMenu
```

В `System/User.ini` задайте класс списка правил для четырёх вкладок браузера серверов.

```ini
[GUI2K4.UT2k4Browser_ServerListPageFavorites]
RulesListBoxClass=ModernHUD.MHRulesListBox

[KFGUI.KFServerListPageFriends]
RulesListBoxClass=ModernHUD.MHRulesListBox

[GUI2K4.UT2k4Browser_ServerListPageLAN]
RulesListBoxClass=ModernHUD.MHRulesListBox

[KFGUI.KFServerListPageInternet]
RulesListBoxClass=ModernHUD.MHRulesListBox
```

Эти же ключи есть в [KillingFloor.launch.ini](config/KillingFloor.launch.ini) и [User.launch.ini](config/User.launch.ini). Заменяйте имеющиеся значения вместо дублирования ключей и сохраняйте кодировку своих INI. Фрагменты `*.visual.ini` содержат графические настройки профиля.
