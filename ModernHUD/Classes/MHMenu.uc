// Настройки оформления меню ModernHUD (System\ModernHUD.ini, раздел [ModernHUD.MHMenu]).
// Accent — акцент текстур меню: red, yellow, blue, pink, white. Текстуры запечены в ванильные пакеты
// (HUD\tools\menu_tex_build.py), нужный вариант ставит сторож mh_autopatch.py, когда игра закрыта.
class MHMenu extends Object
	config(ModernHUD);

var config string Accent;
// Последний сервер для плашки главного меню (пишет MHKeeper.RememberServer)
var config string LastServerName, LastServerAddr, LastServerMap;
// Самопроверка (MHKeeper.RunTest): список через запятую — main, settings, browser, accent:<цвет>. Пусто — выключено.
// После прохода сторож сам очищает строку и закрывает игру. Снимки — команда shot (папка ScreenShots игры).
var config string TestShots;

defaultproperties
{
	Accent="red"
}
