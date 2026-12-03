// Главное меню KF, которое при открытии подключает оверлей ModernHUD к игроку.
// Ставится в KillingFloor.ini: [Engine.GameEngine] MainMenuClass=ModernHUD.MHMainMenu
// (Console=/GUIController=/StreamPlayer= движок KF без ключа -MOD= берёт свои, а MainMenuClass — из ini.)
class MHMainMenu extends KFMainMenu;

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	Super.InitComponent(MyController, MyOwner);
	class'MHOverlay'.static.Install(PlayerOwner());
}

event Opened(GUIComponent Sender)
{
	Super.Opened(Sender);
	class'MHOverlay'.static.Install(PlayerOwner());
}

defaultproperties
{
}
