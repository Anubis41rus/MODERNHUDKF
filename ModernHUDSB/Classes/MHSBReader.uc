// Чтение обработчика «Damage/Healing/Welding/XP +N» Sunrise (SunriseBase.SMHandler_HUD_ShowStats).
// Пакет отдельный: зависит от SunriseBase, и если Sunrise поменяет класс, пропадут только плашки
// наград, а у сервера останется его текст. Собирается против заглушки HUD\SunriseBaseStub.
// Только публичное: FormValue, Clear, Message[].Delay (SumDmg* у сервера закрытые — с ними пакет не грузился).
class MHSBReader extends MHStatsReader;

static function string TakeValue(Object Hdl, int i)
{
	local SMHandler_HUD_ShowStats S;

	S = SMHandler_HUD_ShowStats(Hdl);
	if ( S == None || i < 0 || i > 3 )
		return "";
	return S.FormValue(i);
}

static function float GetDelay(Object Hdl, int i)
{
	local SMHandler_HUD_ShowStats S;

	S = SMHandler_HUD_ShowStats(Hdl);
	if ( S == None || i < 0 || i > 3 )
		return 0;
	return S.Message[i].Delay;
}

static function Reset(Object Hdl)
{
	local SMHandler_HUD_ShowStats S;

	S = SMHandler_HUD_ShowStats(Hdl);
	if ( S != None )
		S.Clear();
}
