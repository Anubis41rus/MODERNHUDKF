// Панель «правила сервера» браузера серверов, которая при создании подключает оверлей ModernHUD.
// Ставится в User.ini во вкладки браузера: RulesListBoxClass=ModernHUD.MHRulesListBox
// Почему так: Console=/GUIController=/StreamPlayer= движок KF без -MOD= подменяет своими,
// главное меню при старте открывается по жёсткому имени, а этот класс браузер берёт из ini.
class MHRulesListBox extends UT2K4Browser_RulesListBox;

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	Super.InitComponent(MyController, MyOwner);
	class'MHOverlay'.static.Install(PlayerOwner());
}

defaultproperties
{
}
