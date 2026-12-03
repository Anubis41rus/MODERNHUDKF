// Presentation only: no targeting, weapon changes or server state.
class MHCrosshair extends Object config(ModernHUD);

var config byte Shape; // 0 off, 1 dot, 2 cross
var config byte ColorIndex;
var config int Size;

static function color Ink()
{
	switch (default.ColorIndex)
	{
		case 1: return class'Canvas'.static.MakeColor(70, 220, 255, 255);
		case 2: return class'Canvas'.static.MakeColor(255, 220, 45, 255);
		case 3: return class'Canvas'.static.MakeColor(255, 100, 210, 255);
		case 4: return class'Canvas'.static.MakeColor(255, 255, 255, 255);
		case 5: return class'Canvas'.static.MakeColor(255, 65, 65, 255);
	}
	return class'Canvas'.static.MakeColor(80, 255, 100, 255);
}

static function Block(Canvas C, float X, float Y, float W, float H, color Col)
{
	C.DrawColor = Col;
	C.SetPos(X, Y);
	C.DrawTile(Texture'Engine.WhiteSquareTexture', W, H, 0, 0, 2, 2);
}

// The game and the settings preview share exactly the same drawing code.
static function DrawAt(Canvas C, float CX, float CY, float Scale)
{
	local float Arm, Thick, Gap, Border, OldX, OldY, OldYL;
	local byte OldStyle;
	local color OldColor, Col, Black;
	local Plane OldMod;

	if ( C == None || default.Shape == 0 || default.Shape > 2 )
		return;
	OldColor = C.DrawColor;
	OldStyle = C.Style;
	OldMod = C.ColorModulate;
	OldX = C.CurX;
	OldY = C.CurY;
	OldYL = C.CurYL;
	C.Style = 5;
	C.ColorModulate.X = 1;
	C.ColorModulate.Y = 1;
	C.ColorModulate.Z = 1;
	C.ColorModulate.W = 1;
	Scale = FMax(0.5, Scale);
	Arm = FMax(1, int(Clamp(default.Size, 1, 12) * Scale + 0.5));
	Thick = FMax(1, int(Scale + 0.5));
	Gap = FMax(2, int(2 * Scale + 0.5));
	Border = FMax(1, int(Scale + 0.5));
	CX = int(CX);
	CY = int(CY);
	Col = Ink();
	Black = class'Canvas'.static.MakeColor(0, 0, 0, 210);
	if ( default.Shape == 1 )
	{
		Block(C, CX - int(Arm / 2) - Border, CY - int(Arm / 2) - Border, Arm + 2 * Border, Arm + 2 * Border, Black);
		Block(C, CX - int(Arm / 2), CY - int(Arm / 2), Arm, Arm, Col);
	}
	else
	{
		Block(C, CX - Gap - Arm - Border, CY - int(Thick / 2) - Border, Arm + 2 * Border, Thick + 2 * Border, Black);
		Block(C, CX + Gap - Border, CY - int(Thick / 2) - Border, Arm + 2 * Border, Thick + 2 * Border, Black);
		Block(C, CX - int(Thick / 2) - Border, CY - Gap - Arm - Border, Thick + 2 * Border, Arm + 2 * Border, Black);
		Block(C, CX - int(Thick / 2) - Border, CY + Gap - Border, Thick + 2 * Border, Arm + 2 * Border, Black);
		Block(C, CX - Gap - Arm, CY - int(Thick / 2), Arm, Thick, Col);
		Block(C, CX + Gap, CY - int(Thick / 2), Arm, Thick, Col);
		Block(C, CX - int(Thick / 2), CY - Gap - Arm, Thick, Arm, Col);
		Block(C, CX - int(Thick / 2), CY + Gap, Thick, Arm, Col);
	}
	C.DrawColor = OldColor;
	C.Style = OldStyle;
	C.ColorModulate = OldMod;
	C.SetPos(OldX, OldY);
	C.CurYL = OldYL;
}

static function DrawGame(Canvas C, PlayerController PC)
{
	local HUD H;
	local Pawn P;
	local KFWeapon W;
	local GUIController GC;
	local KFGameReplicationInfo GRI;
	local KFPlayerReplicationInfo PRI;
	local float OldOrgX, OldOrgY, OldClipX, OldClipY, OldZ;

	if ( C == None || PC == None || PC.Player == None || default.Shape == 0 )
		return;
	H = PC.myHUD;
	P = PC.Pawn;
	if ( H == None || P == None || P.bDeleteMe || P.Health <= 0 || PC.bBehindView
		|| PC.IsDead() || PC.IsSpectating() || H.bHideHUD || H.bShowScoreBoard
		|| H.bShowDebugInfo || P.bHideRegularHUD )
		return;
	if ( PC.ViewTarget != None && PC.ViewTarget != P )
		return;
	GC = GUIController(PC.Player.GUIController);
	if ( GC != None && GC.bActive )
		return;
	if ( KFPlayerController(PC) != None && KFPlayerController(PC).bShopping )
		return;
	PRI = KFPlayerReplicationInfo(PC.PlayerReplicationInfo);
	GRI = KFGameReplicationInfo(PC.GameReplicationInfo);
	if ( (PRI != None && (PRI.bOnlySpectator || PRI.bViewingMatineeCinematic))
		|| (GRI != None && GRI.EndGameType > 0) )
		return;
	W = KFWeapon(P.Weapon);
	if ( W == None || W.bDeleteMe || W.bAimingRifle || PC.bZooming )
		return;
	OldOrgX = C.OrgX;
	OldOrgY = C.OrgY;
	OldClipX = C.ClipX;
	OldClipY = C.ClipY;
	OldZ = C.Z;
	C.SetOrigin(0, 0);
	C.SetClip(C.SizeX, C.SizeY);
	C.Z = 1;
	DrawAt(C, C.SizeX * 0.5, C.SizeY * 0.5, C.SizeY / 768.0);
	C.SetOrigin(OldOrgX, OldOrgY);
	C.SetClip(OldClipX, OldClipY);
	C.Z = OldZ;
}

defaultproperties
{
	Shape=2
	ColorIndex=0
	Size=4
}
