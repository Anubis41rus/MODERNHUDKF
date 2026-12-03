// Render in the native HUD overlay list while ModernHUD replaces DrawHUD.
class MHVisionPass extends HudOverlay;

var class<MHHealthReader> HealthReader;

simulated function Render(Canvas C)
{
	local HUDKillingFloor H;
	local PlayerController PC;
	local color SavedColor;
	local byte SavedStyle;
	local float SavedX, SavedY, SavedYL;

	H = HUDKillingFloor(Owner);
	if ( H == None || H.PawnOwner == None || H.PawnOwnerPRI == None || !H.PawnOwner.bHideRegularHUD )
		return;
	PC = H.PlayerOwner;
	if ( PC == None )
		return;

	SavedColor = C.DrawColor;
	SavedStyle = C.Style;
	SavedX = C.CurX;
	SavedY = C.CurY;
	SavedYL = C.CurYL;
	class'MHNativeHUD'.static.Modulated(H);
	H.DrawModOverlay(C);
	if ( H.IsA('SRHUDKillingFloor') && bool(PC.ConsoleCommand("get ini:Engine.Engine.ViewportManager Bloom")) )
		PC.PostFX_SetActive(0, true);

	class'MHNativeHUD'.static.Alpha(H);
	C.Style = 5;
	H.DrawDamageIndicators(C);
	if ( HealthReader != None )
		HealthReader.static.DrawScreenFlash(H, C);

	C.Style = SavedStyle;
	C.DrawColor = SavedColor;
	C.CurX = SavedX;
	C.CurY = SavedY;
	C.CurYL = SavedYL;
}

defaultproperties
{
	bHidden=true
	bGameRelevant=true
	RemoteRole=ROLE_None
}
