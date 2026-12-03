// Чтение «Damage/Healing/Welding/XP +N» Sunrise (SunriseBase.SMHandler_HUD_ShowStats). Сам ModernHUD
// от SunriseBase не зависит: реализация — ModernHUDSB.MHSBReader, грузится по имени только на Sunrise.
// Суммы у сервера закрытые (SumDmg* без флага Public — импорт из чужого пакета не грузится),
// поэтому берём прибавку его публичной FormValue и сразу обнуляем Clear: копим сами, сервер не рисует.
class MHStatsReader extends Object
	abstract;

// i: 0 урон, 1 лечение, 2 сварка, 3 опыт. Накоплено сервером с прошлого Reset: «1.234.567» или ""
static function string TakeValue(Object Hdl, int i)
{
	return "";
}

// сколько секунд сервер держит строку i на экране
static function float GetDelay(Object Hdl, int i)
{
	return 0;
}

// обнулить суммы сервера (его HudShow после этого ничего не рисует)
static function Reset(Object Hdl);
