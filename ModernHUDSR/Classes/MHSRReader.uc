// Чтение LocalMessages худа Sunrise: SRHUDBase (SunriseHUD.u) отдаёт строку целиком —
// так же пишет туда ленту убийств SRMessageKills. Пакет отдельный: зависит от SunriseHUD,
// и если Sunrise поменяет SRHUDBase, сломается только лента, а не весь ModernHUD.
// Собирается против заглушки HUD\SunriseHUDStub (те же имена и сигнатуры), в игре
// связывается с настоящим SunriseHUD.u из кэша.
class MHSRReader extends MHMsgReader;

static function bool Read(HUD H, int i, out class<LocalMessage> MC, out string Text, out color Col, out float LifeTime,
	out PlayerReplicationInfo PRI, out Object Obj, out float EndOfLife)
{
	local SRHUDBase B;
	local HudBase.HudLocalizedMessage M;

	B = SRHUDBase(H);
	if ( B == None )
		return false;
	M = B.GetHudLocalizedMessage(i);
	if ( M.Message == None )
		return false;
	MC = M.Message;
	Text = M.StringMessage;
	Col = M.DrawColor;
	LifeTime = M.LifeTime;
	EndOfLife = M.EndOfLife;
	PRI = M.RelatedPRI;
	Obj = M.OptionalObject;
	return true;
}

static function Blank(HUD H, int i)
{
	local SRHUDBase B;
	local HudBase.HudLocalizedMessage M;

	B = SRHUDBase(H);
	if ( B == None )
		return;
	M = B.GetHudLocalizedMessage(i);
	M.StringMessage = "";
	B.SetHudLocalizedMessage(M, i);
}
