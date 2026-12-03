// Чтение строк HUD.LocalMessages худа сервера. Сам ModernHUD этого не может: ucc не даёт
// обращаться к чужому полю больше 255 байт (массив — 576). Реализация для Sunrise —
// ModernHUDSR.MHSRReader (через SRHUDBase.Get/SetHudLocalizedMessage), грузится по имени.
class MHMsgReader extends Object
	abstract;

static function bool Read(HUD H, int i, out class<LocalMessage> MC, out string Text, out color Col, out float LifeTime,
	out PlayerReplicationInfo PRI, out Object Obj, out float EndOfLife)
{
	return false;
}

// стереть текст строки i: сервер рисует пустую строку, текст показывает ModernHUD
static function Blank(HUD H, int i);
