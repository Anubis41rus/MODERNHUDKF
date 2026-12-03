// ЗАГЛУШКА только для сборки ModernHUDSB. Имена и типы — как у SunriseBase.SMHandler_HUD_ShowStats
// (кэш D6E50AFC…, 30.10.2026). Объявлено только публичное, что зовёт ModernHUDSB: в игре всё
// связывается с настоящим классом по имени. SumDmg/SumDmgK/SumDmgM/SumDmgTime у сервера без флага
// Public — ссылка на них из чужого пакета не грузится («не удалось разрешить импорт»), не объявлять.
class SMHandler_HUD_ShowStats extends SMHandlerCore;

struct StructMessage
{
	var string String;
	var color Color;
	var float Delay;
};

var StructMessage Message[4];

function string FormValue(int Index)
{
	return "";
}

function Clear();
