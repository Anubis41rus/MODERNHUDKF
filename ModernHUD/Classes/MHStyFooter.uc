// Нижние кнопки окон со светлым текстом. Вместо KFGUI.KF_FooterButton: обычный и выключенный цвет
// KF_FooterButton наследует от GUI2K4.STY2FooterButton, а GUI2K4.u сервер сверяет по содержимому.
// Имя короткое — строка в DefaultStyleNames должна остаться той же длины (21 символ).
// Ещё это ранний вход ModernHUD: стиль создаётся вместе с GUIController при запуске игры, до главного меню.
class MHStyFooter extends KF_FooterButton;

event Initialize()
{
	Super.Initialize();
	class'MHMainLook'.static.Arm(Controller);
}

defaultproperties
{
	FontColors(0)=(R=230,G=230,B=232,A=255)
	FontColors(1)=(R=255,G=255,B=255,A=255)
	FontColors(2)=(R=255,G=255,B=255,A=255)
	FontColors(3)=(R=255,G=255,B=255,A=255)
	FontColors(4)=(R=122,G=122,B=128,A=255)
}
