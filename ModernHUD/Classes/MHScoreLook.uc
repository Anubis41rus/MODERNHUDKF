// Keep Sunrise's table, statistics and sorting; fit only cramped captions.
class MHScoreLook extends Object;

struct SavedCaption
{
	var string Key, Raw;
};
var array<SavedCaption> Saved;
var ScoreBoard Board;
var string SavedLanguage;
var Canvas WorkCanvas;
var string WorkKey, WorkShort;
var float WorkWidth;
struct ScoreColumn
{
	var string Key, RU, EN;
};
var ScoreColumn Columns[8];

final function FitCurrentCaption()
{
	local string Raw, Value;
	local float TW, TH;
	local int N;

	Raw = Board.GetPropertyText(WorkKey);
	if ( Raw == "" )
		return;
	N = Saved.Length;
	Saved.Length = N + 1;
	Saved[N].Key = WorkKey;
	Saved[N].Raw = Raw;
	Value = Raw;
	if ( Left(Value, 1) == "\"" )
		Value = Mid(Value, 1, Len(Value) - 2);
	WorkCanvas.StrLen(Value, TW, TH);
	if ( TW <= WorkWidth )
		return;
	Value = class'MHSetSkin'.static.FitS(WorkCanvas, WorkShort, FMax(1, WorkWidth));
	Board.SetPropertyText(WorkKey, "\"" $ Value $ "\"");
}

final function Restore()
{
	local int I;

	if ( Board != None && !Board.bDeleteMe )
	{
		for ( I = 0; I < Saved.Length; I++ )
			Board.SetPropertyText(Saved[I].Key, Saved[I].Raw);
		if ( SavedLanguage != "" )
			Board.SetPropertyText("bScoreLangEN", SavedLanguage);
	}
	Saved.Length = 0;
	Board = None;
	SavedLanguage = "";
	WorkCanvas = None;
}

final function Draw(Canvas C, ScoreBoard SB)
{
	local Font OldFont;
	local float OldSX, OldSY, ColumnW;
	local int FontIndex, ColumnIndex;
	local bool bEnglish;

	Restore();
	if ( SB == None || SB.bDeleteMe )
		return;
	if ( !SB.IsA('SRScoreBoard') && !SB.IsA('SRScoreBoardAlt') )
	{
		SB.DrawScoreboard(C);
		return;
	}
	Board = SB;
	WorkCanvas = C;
	SavedLanguage = Board.GetPropertyText("bScoreLangEN");
	bEnglish = SavedLanguage ~= "True" || SavedLanguage ~= string(true);
	OldFont = C.Font;
	OldSX = C.FontScaleX;
	OldSY = C.FontScaleY;
	// The table can reduce this font further when many players are present.
	// Measure at its largest possible size for the current screen width.
	if ( C.ClipX < 600 )
		FontIndex = 4;
	else if ( C.ClipX < 800 )
		FontIndex = 3;
	else if ( SB.IsA('SRScoreBoardAlt') )
	{
		if ( C.ClipX < 1300 )
			FontIndex = 2;
		else if ( C.ClipX < 1500 )
			FontIndex = 1;
	}
	else if ( C.ClipX < 1000 )
		FontIndex = 2;
	else if ( C.ClipX < 1200 )
		FontIndex = 1;
	C.Font = class'ROHud'.static.LoadMenuFontStatic(FontIndex);
	C.FontScaleX = 1;
	C.FontScaleY = 1;
	if ( SB.IsA('SRScoreBoardAlt') )
		ColumnW = FMax(1, C.ClipX * 0.04 - 2);
	else
		ColumnW = FMax(1, C.ClipX * 0.075 - 2);
	for ( ColumnIndex = 0; ColumnIndex < 8; ColumnIndex++ )
	{
		if ( ColumnIndex == 7 && !SB.IsA('SRScoreBoardAlt') )
			continue;
		WorkWidth = ColumnW;
		if ( ColumnIndex == 4 && SB.IsA('SRScoreBoardAlt') )
			WorkWidth = FMax(1, C.ClipX * 0.055 - 2);
		WorkKey = Columns[ColumnIndex].Key $ "RU";
		WorkShort = Columns[ColumnIndex].RU;
		FitCurrentCaption();
		WorkKey = Columns[ColumnIndex].Key $ "EN";
		WorkShort = Columns[ColumnIndex].EN;
		FitCurrentCaption();
		WorkKey = Columns[ColumnIndex].Key;
		if ( bEnglish )
			WorkShort = Columns[ColumnIndex].EN;
		else
			WorkShort = Columns[ColumnIndex].RU;
		FitCurrentCaption();
	}
	C.Font = OldFont;
	C.FontScaleX = OldSX;
	C.FontScaleY = OldSY;
	SB.DrawScoreboard(C);
	// Local instance properties last for this draw only. No class defaults change.
	Restore();
}

defaultproperties
{
	Columns(0)=(Key="KillsText",RU="Уб.",EN="Kills")
	Columns(1)=(Key="HealText",RU="Леч.",EN="Heal")
	Columns(2)=(Key="DiesText",RU="См.",EN="Dead")
	Columns(3)=(Key="TKText",RU="Т.К.",EN="T.K.")
	Columns(4)=(Key="TimeText",RU="Время",EN="Time")
	Columns(5)=(Key="HealthText",RU="HP",EN="HP")
	Columns(6)=(Key="NetText",RU="Пинг",EN="Ping")
	Columns(7)=(Key="DMGText",RU="Урон",EN="Dmg")
}
