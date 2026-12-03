// Стиль RoundScaledButton со светлым текстом под тёмные кнопки (menu_tex_build.py). Подставляется вместо
// ROInterface.ROSTY_RoundScaledButton в KFGUI.KFGUIController.DefaultStyleNames (menu_style_patch.py, строка
// той же длины). ROInterface.u сервер сверяет по содержимому, поэтому цвет меняем здесь, а не в пакете.
class MHStyle_RoundScaledButton extends ROSTY_RoundScaledButton;

defaultproperties
{
	FontColors(0)=(R=230,G=230,B=232,A=255)
	FontColors(4)=(R=122,G=122,B=128,A=255)
}
