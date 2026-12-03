// ЗАГЛУШКА только для сборки ModernHUDSR (mh_build.py собирает её как пакет SunriseHUD и сразу
// убирает из System). В игру не ставить: настоящий SunriseHUD.u приходит с сервера Sunrise.
// Имена и сигнатуры — как у SunriseHUD.SRHUDBase (кэш E231BD0C…, 10.08.2026).
class SRHUDBase extends HUDKillingFloor;

function HudLocalizedMessage GetHudLocalizedMessage(byte Index)
{
	return LocalMessages[Index];
}

function SetHudLocalizedMessage(HudLocalizedMessage Message, byte Index)
{
	LocalMessages[Index] = Message;
}
