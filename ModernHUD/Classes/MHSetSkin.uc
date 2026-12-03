// РџРѕРјРѕС‰РЅРёРє РѕРєРЅР° В«РџР°СЂР°РјРµС‚СЂС‹В» (KFSettingsPage) РґР»СЏ MHSetLook: СЂР°СЃРєР»Р°РґРєР° РІРєР»Р°РґРѕРє Рё РѕС‚СЂРёСЃРѕРІРєР° РїСѓРЅРєС‚РѕРІ РєР°Рє РІ РґРµРјРєРµ
// (HUD\mockup\menu_demo_src.html, СЌРєСЂР°РЅ #set: .stp, .srow, .sw, .dd, .range, .num, .keys, .mhbox).
// РќР°СЃР»РµРґРЅРёРє MHSkin, С‡С‚РѕР±С‹ Р¶РёС‚СЊ РІ РјР°СЃСЃРёРІРµ MHSettingsLook.Skins (РёРЅР°С‡Рµ СЃРѕР±РµСЂС‘С‚ GC). РЎРІРѕРё РґРµР»РµРіР°С‚С‹: SDraw, SPre, SClick,
// SDrawItem, SItemH, NoDraw (С„СѓРЅРєС†РёСЋ MHSkin.Draw РЅРµ С‚СЂРѕРіР°РµРј, Kind РЅРµ РёСЃРїРѕР»СЊР·СѓРµРј вЂ” Сѓ РЅР°СЃ РїРѕР»Рµ Mode).
//
// РћРґРёРЅ РїРѕРјРѕС‰РЅРёРє-РІРєР»Р°РґРєР° (Mode = M_TAB, T = РїР°РЅРµР»СЊ РІРєР»Р°РґРєРё) РЅР° РєР°Р¶РґСѓСЋ РёР· 6 РІРєР»Р°РґРѕРє:
//  - СЃРѕР±РёСЂР°РµС‚ СЃРµРєС†РёРё Рё РёС… РїСѓРЅРєС‚С‹ (AlignStack) Рё СЂРµС€Р°РµС‚ РєРѕР»РѕРЅРєСѓ: СЃРµРєС†РёРё РІ РґРІРµ РєРѕР»РѕРЅРєРё РЅР° РІСЃСЋ С€РёСЂРёРЅСѓ РѕРєРЅР°;
//  - РІ OnPreDraw СЃРµРєС†РёР№ (РІРјРµСЃС‚Рѕ GUISectionBackground.InternalPreDraw / AutoPosition) СЂР°СЃРєР»Р°РґС‹РІР°РµС‚ РїСѓРЅРєС‚С‹ СЃС‚СЂРѕРєР°РјРё:
//    РїРѕРґРїРёСЃСЊ СЃР»РµРІР°, СЌР»РµРјРµРЅС‚ СЃРїСЂР°РІР°, РІС‹СЃРѕС‚Р° СЃС‚СЂРѕРєРё вЂ” РѕС‚ С€СЂРёС„С‚Р°, РїСЂРё РЅРµС…РІР°С‚РєРµ РјРµСЃС‚Р° СЃС‚СЂРѕРєРё СѓР¶РёРјР°СЋС‚СЃСЏ (С€СЂРёС„С‚ РјРµР»СЊС‡Рµ);
//  - РІ OnDraw РїР°РЅРµР»Рё СЂРёСЃСѓРµС‚ С‚С‘РјРЅСѓСЋ РїРѕРґР»РѕР¶РєСѓ, РїРѕРґРїРёСЃРё СЃРµРєС†РёР№ (РјРµР»РєРёРµ Р·Р°РіР»Р°РІРЅС‹Рµ), РїРѕРґРїРёСЃРё СЃС‚СЂРѕРє Рё СЂР°Р·РґРµР»РёС‚РµР»Рё;
//    РІРѕ РІРєР»Р°РґРєРµ В«РРЅС‚РµСЂС„РµР№СЃВ» вЂ” Р±Р»РѕРє ModernHUD РІ СЂР°РјРєРµ Р°РєС†РµРЅС‚Р° (РєР°Рє .mhbox).
// РћСЃС‚Р°Р»СЊРЅС‹Рµ РїРѕРјРѕС‰РЅРёРєРё вЂ” РїРѕ РѕРґРЅРѕРјСѓ РЅР° СЌР»РµРјРµРЅС‚ (Сѓ OnDraw РЅРµС‚ РѕС‚РїСЂР°РІРёС‚РµР»СЏ): РїРµСЂРµРєР»СЋС‡Р°С‚РµР»СЊ, РІС‹РїР°РґР°СЋС‰РёР№ СЃРїРёСЃРѕРє (РїРѕР»Рµ,
// СЃС‚СЂРµР»РєР°, СЃС‚СЂРѕРєРё СЃРїРёСЃРєР°), РїРѕР»Р·СѓРЅРѕРє, С‡РёСЃР»РѕРІРѕРµ РїРѕР»Рµ В«в€’ +В», РїРѕР»Рµ РІРІРѕРґР°, СЃС‚СЂРѕРєРё С‚Р°Р±Р»РёС†С‹ РєР»Р°РІРёС€, РїРѕРґСЃРєР°Р·РєР°.
// РќР°СЃС‚СЂРѕР№РєРё, СЃРѕС…СЂР°РЅРµРЅРёРµ Рё РїРѕРІРµРґРµРЅРёРµ KF РЅРµ РјРµРЅСЏСЋС‚СЃСЏ: РґРІРёРіР°РµРј Рё РїРµСЂРµСЂРёСЃРѕРІС‹РІР°РµРј С‚РѕР»СЊРєРѕ РіРѕС‚РѕРІС‹Рµ СЌР»РµРјРµРЅС‚С‹.
// РЎС‚СЂРѕРєРё СЃ РєРёСЂРёР»Р»РёС†РµР№ вЂ” С‚РѕР»СЊРєРѕ РІ defaultproperties.
class MHSetSkin extends MHSkin;

const M_TAB    = 20;   // РІРєР»Р°РґРєР°: T вЂ” РїР°РЅРµР»СЊ
const M_HIDE   = 21;   // РЅРµ СЂРёСЃРѕРІР°С‚СЊ (РїРѕРґРїРёСЃРё РїСѓРЅРєС‚РѕРІ СЂРёСЃСѓРµС‚ РІРєР»Р°РґРєР°, РїСЂРµРІСЊСЋ С…СѓРґР° Рё С‚.Рї.)
const M_CHECK  = 22;   // GUICheckBoxButton вЂ” РїРµСЂРµРєР»СЋС‡Р°С‚РµР»СЊ
const M_COMBO  = 23;   // GUIComboBox вЂ” С‚С‘РјРЅРѕРµ РїРѕР»Рµ СЃ СЂР°РјРєРѕР№ Рё СЃС‚СЂРµР»РєРѕР№
const M_TEXT   = 24;   // GUIEditBox РІРЅСѓС‚СЂРё РїРѕР»СЏ (С‚РµРєСЃС‚ Рё РєСѓСЂСЃРѕСЂ)
const M_EDIT   = 25;   // GUIEditBox РѕС‚РґРµР»СЊРЅРѕ (moEditBox): РїРѕР»Рµ, С‚РµРєСЃС‚, РєСѓСЂСЃРѕСЂ
const M_NUM    = 26;   // GUINumericEdit / GUIFloatEdit вЂ” РїРѕР»Рµ
const M_SPIN   = 27;   // GUISpinnerButton вЂ” В«в€’ +В» РїРѕ РіРѕСЂРёР·РѕРЅС‚Р°Р»Рё
const M_SLIDER = 28;   // GUISlider вЂ” С‚РѕРЅРєР°СЏ РґРѕСЂРѕР¶РєР°, Р·Р°Р»РёРІРєР° Р°РєС†РµРЅС‚РѕРј, РєРІР°РґСЂР°С‚РЅС‹Р№ РїРѕР»Р·СѓРЅРѕРє
const M_ITEM   = 29;   // GUIList РІС‹РїР°РґР°СЋС‰РµРіРѕ СЃРїРёСЃРєР° вЂ” СЃС‚СЂРѕРєРё
const M_BIND   = 30;   // GUIMultiColumnList В«РЈРїСЂР°РІР»РµРЅРёСЏВ» вЂ” СЃС‚СЂРѕРєРё РґРµР№СЃС‚РІРёР№ Рё РєР»Р°РІРёС€
const M_HINT   = 31;   // GUILabel РїРѕРґСЃРєР°Р·РєРё В«РЈРїСЂР°РІР»РµРЅРёСЏВ»

var int Mode;
var MHSetSkin Tab;              // РїРѕРјРѕС‰РЅРёРє РІРєР»Р°РґРєРё, Рє РєРѕС‚РѕСЂРѕР№ РѕС‚РЅРѕСЃРёС‚СЃСЏ СЌР»РµРјРµРЅС‚

// ---- С‚РѕР»СЊРєРѕ Сѓ РІРєР»Р°РґРєРё ----
var int TabKind;                // 1 РёРіСЂР°, 2 РёР·РѕР±СЂР°Р¶РµРЅРёРµ, 3 Р·РІСѓРє, 4 СѓРїСЂР°РІР»РµРЅРёРµ, 5 РјС‹С€СЊ, 6 РёРЅС‚РµСЂС„РµР№СЃ
var MHHudTab1 Hud;              // РІРєР»Р°РґРєР° В«РРЅС‚РµСЂС„РµР№СЃВ» СЃ РЅР°С€РёРј Р±Р»РѕРєРѕРј
var array<GUISectionBackground> Secs;
var array<int> SecCol;          // 0 вЂ” Р»РµРІР°СЏ РєРѕР»РѕРЅРєР°, 1 вЂ” РїСЂР°РІР°СЏ
var array<string> SecCap;       // СЃРІРѕСЏ РїРѕРґРїРёСЃСЊ СЃРµРєС†РёРё ("" вЂ” РїРѕРґРїРёСЃСЊ KF)
var array<float> SecX, SecY, SecW, SecH;
var array<GUIComponent> Items;  // РїСѓРЅРєС‚С‹ РїРѕ РїРѕСЂСЏРґРєСѓ
var array<int> ItemSec;         // РЅРѕРјРµСЂ СЃРµРєС†РёРё РїСѓРЅРєС‚Р°
var array<float> RX, RY, RW, RH, RC;   // СЃС‚СЂРѕРєР° РїСѓРЅРєС‚Р° (RH = 0 вЂ” СЃРєСЂС‹С‚) Рё С€РёСЂРёРЅР° СЌР»РµРјРµРЅС‚Р° СЃРїСЂР°РІР°
var Font FBig, FSm, FRow, FVal; // С€СЂРёС„С‚С‹: РєСЂСѓРїРЅС‹Р№ (UT2MenuFont), РјРµР»РєРёР№, РїРѕРґРїРёСЃРё СЃС‚СЂРѕРє, Р·РЅР°С‡РµРЅРёСЏ РІ РїРѕР»СЏС…
var float BigH, SmH, RowFH, ValH, CtrlH, RowH, CapH, ImgH;
var float BoxX, BoxY, BoxW, BoxH, BoxRowH, BoxPad, BoxCtl, BoxSwW;
var float BoxColW, CrossX, CrossW, CrossCtlY, PreviewX, PreviewY, PreviewW;

var string AccentText, BoxCap, HudCapR, PendText;

// ======================================================================================================
// РЎРѕР·РґР°РЅРёРµ
// ======================================================================================================

// РџРѕРјРѕС‰РЅРёРє РІРєР»Р°РґРєРё РґР»СЏ РїР°РЅРµР»Рё Pn (None вЂ” РІРєР»Р°РґРєР° РЅРµ РёР· РѕРєРЅР° В«РџР°СЂР°РјРµС‚СЂС‹В» KF).
static function MHSetSkin MakeTab(MHSettingsLook Look, GUITabPanel Pn)
{
	local MHSetSkin S;
	local int K;

	if ( Look == None || Pn == None )
		return None;
	if ( KFGameSettings(Pn) != None )
		K = 1;
	else if ( KFTab_DetailSettings(Pn) != None )
		return None;	// native Display/Image tab: custom skin broke toggles saving
	else if ( KFAudioSettingsTab(Pn) != None )
		K = 3;
	else if ( KFTab_Controls(Pn) != None )
		K = 4;
	else if ( KFInputSettings(Pn) != None )
		K = 5;
	else if ( KFHudSettings(Pn) != None )
		K = 6;
	else
		return None;
	S = new class'MHSetSkin';
	S.T = Pn;
	S.L = Look;
	S.Mode = M_TAB;
	S.TabKind = K;
	S.Tab = S;
	Look.Skins[Look.Skins.Length] = S;
	S.Build();
	S.Hook();
	return S;
}

function bool IsTabOf(GUIComponent Pn)
{
	return Mode == M_TAB && T == Pn;
}

function Build()
{
	local int i, s;
	local KFTab_DetailSettings D;
	local KFHudSettings HS;
	local KFTab_Controls KC;
	local GUIMultiColumnList Li;

	switch ( TabKind )
	{
		case 1:
			AddSec(KFGameSettings(T).i_BG1, 0, "", false);
			AddSec(KFGameSettings(T).i_BG2, 1, "", false);
			break;
		case 2:
			break;	// unreachable, handled in MakeTab kind detection
		case 3:
			AddSec(KFAudioSettingsTab(T).i_BG1, 0, "", false);
			AddSec(KFAudioSettingsTab(T).i_BG3, 1, "", false);
			break;
		case 4:
			KC = KFTab_Controls(T);
			AddSec(KC.i_BG1, 0, "", true);
			Sub(KC.l_Hint, M_HINT);
			Li = KC.li_Binds;
			if ( Li == None && KC.lb_Binds != None )
				Li = KC.lb_Binds.List;
			if ( Li != None )
			{
				Sub(Li, M_BIND);
				// РґРµР№СЃС‚РІРёРµ вЂ” С€РёСЂРµ, РґРІРµ РєРѕР»РѕРЅРєРё РєР»Р°РІРёС€ РїРѕСѓР¶Рµ (РєР°Рє РІ РґРµРјРєРµ)
				Li.InitColumnPerc[0] = 0.60;
				Li.InitColumnPerc[1] = 0.20;
				Li.InitColumnPerc[2] = 0.20;
				Li.bInit = true;
			}
			break;
		case 5:
			AddSec(KFInputSettings(T).i_BG1, 0, "", false);
			AddSec(KFInputSettings(T).i_BG3, 1, "", false);
			break;
		case 6:
			// СЃР»РµРІР° С„Р»Р°Р¶РєРё, СЃРїСЂР°РІР° С‡РёСЃР»Р° Рё РїСЂРѕР·СЂР°С‡РЅРѕСЃС‚СЊ; РїСЂРµРІСЊСЋ С…СѓРґР° KF РЅРµ РїРѕРєР°Р·С‹РІР°РµРј
			HS = KFHudSettings(T);
			Hud = MHHudTab1(T);
			AddSec(HS.i_BG1, 0, "", true);
			s = AddSec(HS.i_BG2, 1, HudCapR, true);
			if ( HS.i_BG1 != None )
			{
				for ( i = 0; i < HS.i_BG1.AlignStack.Length; i++ )
					if ( moCheckBox(HS.i_BG1.AlignStack[i]) != None )
						AddItem(HS.i_BG1.AlignStack[i], 0);
				for ( i = 0; i < HS.i_BG1.AlignStack.Length; i++ )
					if ( moCheckBox(HS.i_BG1.AlignStack[i]) == None )
						AddItem(HS.i_BG1.AlignStack[i], s);
			}
			AddItem(HS.sl_Opacity, s);
			Sub(HS.i_Scale, M_HIDE);
			Sub(HS.i_PreviewBG, M_HIDE);
			Sub(HS.i_Preview, M_HIDE);
			if ( Hud != None )
			{
				Sub(Hud.l_Title, M_HIDE);
				Sub(Hud.l_Note, M_HIDE);
				SkinItem(Hud.ch_MHEnabled);
				SkinItem(Hud.ch_MHWheel);
				SkinItem(Hud.co_CrossShape);
				SkinItem(Hud.sl_CrossSize);
			}
			break;
	}
}

// РЎРµРєС†РёСЏ РІ РєРѕР»РѕРЅРєСѓ Col; РїСѓРЅРєС‚С‹ вЂ” РёР· РµС‘ AlignStack (bNoItems вЂ” РїСѓРЅРєС‚С‹ РґРѕР±Р°РІР»СЏСЋС‚СЃСЏ РѕС‚РґРµР»СЊРЅРѕ). Р’РѕР·РІСЂР°С‰Р°РµС‚ РЅРѕРјРµСЂ СЃРµРєС†РёРё.
function int AddSec(GUISectionBackground S, int Col, string Cap, bool bNoItems)
{
	local int i, n;

	if ( S == None )
		return -1;
	n = Secs.Length;
	Secs[n] = S;
	SecCol[n] = Col;
	SecCap[n] = Cap;
	if ( !bNoItems )
		for ( i = 0; i < S.AlignStack.Length; i++ )
			AddItem(S.AlignStack[i], n);
	return n;
}

function AddItem(GUIComponent Co, int S)
{
	local int n;

	if ( Co == None || S < 0 )
		return;
	n = Items.Length;
	Items[n] = Co;
	ItemSec[n] = S;
	SkinItem(Co);
}

// РџРѕРјРѕС‰РЅРёРєРё РґР»СЏ С‡Р°СЃС‚РµР№ РїСѓРЅРєС‚Р°: РїРѕРґРїРёСЃСЊ KF РїСЂСЏС‡РµРј (РµС‘ СЂРёСЃСѓРµС‚ РІРєР»Р°РґРєР°), СЌР»РµРјРµРЅС‚ СЃРїСЂР°РІР° вЂ” СЃРІРѕР№ РІРёРґ.
function SkinItem(GUIComponent Co)
{
	local GUIComboBox CB;

	if ( GUIMenuOption(Co) == None )
		return;
	// С„РѕРЅ РїСѓРЅРєС‚Р° РїРѕРґ РјС‹С€СЊСЋ/РІ С„РѕРєСѓСЃРµ СЂРёСЃСѓРµС‚ РµРіРѕ СЃС‚РёР»СЊ (buttonGreyLight01 вЂ” Р°РєС†РµРЅС‚РЅР°СЏ С‚РµРєСЃС‚СѓСЂР°): РїСЂРё Р±РµР»РѕРј Р°РєС†РµРЅС‚Рµ
	// СЃС‚СЂРѕРєР° СЃС‚Р°РЅРѕРІРёР»Р°СЃСЊ Р±РµР»РѕР№ Рё С‚РµРєСЃС‚ РЅРµ С‡РёС‚Р°Р»СЃСЏ. РџРѕРґСЃРІРµС‚РєСѓ СЃС‚СЂРѕРєРё СЂРёСЃСѓРµС‚ РІРєР»Р°РґРєР° (DrawPanelRow) вЂ” СЃС‚РёР»СЊ СѓР±РёСЂР°РµРј.
	Co.Style = None;
	Sub(GUIMenuOption(Co).MyLabel, M_HIDE);
	if ( moCheckBox(Co) != None )
		Sub(moCheckBox(Co).MyCheckBox, M_CHECK);
	else if ( moComboBox(Co) != None )
	{
		CB = moComboBox(Co).MyComboBox;
		if ( CB != None )
		{
			Sub(CB, M_COMBO);
			Sub(CB.Edit, M_TEXT);
			Sub(CB.MyShowListBtn, M_HIDE);
			Sub(CB.List, M_ITEM);
		}
	}
	else if ( moSlider(Co) != None )
		Sub(moSlider(Co).MySlider, M_SLIDER);
	else if ( moNumericEdit(Co) != None )
	{
		if ( moNumericEdit(Co).MyNumericEdit != None )
		{
			Sub(moNumericEdit(Co).MyNumericEdit, M_NUM);
			Sub(moNumericEdit(Co).MyNumericEdit.MyEditBox, M_TEXT);
			Sub(moNumericEdit(Co).MyNumericEdit.MySpinner, M_SPIN);
		}
	}
	else if ( moFloatEdit(Co) != None )
	{
		if ( moFloatEdit(Co).MyNumericEdit != None )
		{
			Sub(moFloatEdit(Co).MyNumericEdit, M_NUM);
			Sub(moFloatEdit(Co).MyNumericEdit.MyEditBox, M_TEXT);
			Sub(moFloatEdit(Co).MyNumericEdit.MySpinner, M_SPIN);
		}
	}
	else if ( moEditBox(Co) != None )
		Sub(moEditBox(Co).MyEditBox, M_EDIT);
}


// Native-layout control skin: draw-only inner checkbox, no label hide/container move/item registration.
// Used for KFTab_DetailSettings (TabKind 2) so SaveSettings/WeatherEffects and other toggles keep working.
function SkinNativeControl(GUIComponent Co)
{
	if ( GUIMenuOption(Co) == None )
		return;
	if ( moCheckBox(Co) != None )
		Sub(moCheckBox(Co).MyCheckBox, M_CHECK);
}
function MHSetSkin Sub(GUIComponent Co, int M)
{
	local MHSetSkin S;

	if ( Co == None )
		return None;
	S = new class'MHSetSkin';
	S.T = Co;
	S.L = L;
	S.Mode = M;
	S.Tab = self;
	L.Skins[L.Skins.Length] = S;
	S.Hook();
	return S;
}

// РќР°Р·РЅР°С‡РёС‚СЊ РґРµР»РµРіР°С‚С‹ С†РµР»Рё (РїРѕРІС‚РѕСЂРЅРѕ вЂ” Р±РµР·РѕРїР°СЃРЅРѕ: MHSettingsLook РјРѕРі РЅР°Р·РЅР°С‡РёС‚СЊ СЃРІРѕРё РЅРѕРІС‹Рј СЌР»РµРјРµРЅС‚Р°Рј РґРѕ РЅР°СЃ).
function Hook()
{
	local int i;

	if ( T == None || L == None )
		return;
	switch ( Mode )
	{
		case M_TAB:
			T.OnDraw = SDraw;
			for ( i = 0; i < Secs.Length; i++ )
				if ( Secs[i] != None )
				{
					Secs[i].OnDraw = NoDraw;
					Secs[i].OnPreDraw = SPre;
				}
			break;
		case M_HIDE:
			T.OnDraw = NoDraw;
			break;
		case M_SPIN:
			T.OnDraw = SDraw;
			T.OnClick = SClick;
			break;
		case M_ITEM:
			if ( GUIListBase(T) != None )
				GUIListBase(T).OnDrawItem = SDrawItem;
			break;
		case M_BIND:
			if ( GUIVertList(T) != None )
			{
				GUIVertList(T).OnDrawItem = SDrawItem;
				GUIVertList(T).GetItemHeight = SItemH;
			}
			break;
		default:
			T.OnDraw = SDraw;
	}
}

// ======================================================================================================
// Р Р°СЃРєР»Р°РґРєР° РІРєР»Р°РґРєРё (РёР· OnPreDraw РµС‘ СЃРµРєС†РёР№, РІ РїРёРєСЃРµР»СЏС…; РїРѕР·РёС†РёРё вЂ” РґРѕР»СЏРјРё РѕС‚ РІР»Р°РґРµР»СЊС†Р°)
// ======================================================================================================

function bool SPre(Canvas C)
{
	if ( Mode == M_TAB )
		Layout(C);
	return false;
}

// РџРѕР·РёС†РёСЏ СЌР»РµРјРµРЅС‚Р° РІ РїРёРєСЃРµР»СЏС… СЌРєСЂР°РЅР° -> РґРѕР»Рё РѕС‚ РІР»Р°РґРµР»СЊС†Р° (РїР°РЅРµР»Рё РІРєР»Р°РґРєРё).
function Place(GUIComponent Co, float X, float Y, float W, float H)
{
	local GUIComponent Own;
	local float OW, OH;

	if ( Co == None )
		return;
	Own = Co.MenuOwner;
	if ( Own == None )
		return;
	OW = Own.ActualWidth();
	OH = Own.ActualHeight();
	if ( OW < 1 || OH < 1 )
		return;
	Co.bBoundToParent = true;
	Co.bScaleToParent = true;
	Co.WinLeft = (X - Own.ActualLeft()) / OW;
	Co.WinTop = (Y - Own.ActualTop()) / OH;
	Co.WinWidth = W / OW;
	Co.WinHeight = H / OH;
}

// РџСѓРЅРєС‚ KF РІРѕ РІСЃСЋ СЃС‚СЂРѕРєСѓ: РїРѕРґРїРёСЃСЊ СЃР»РµРІР° (РµС‘ СЂРёСЃСѓРµРј СЃР°РјРё), СЌР»РµРјРµРЅС‚ С€РёСЂРёРЅРѕР№ CW РїСЂРёР¶Р°С‚ РІРїСЂР°РІРѕ.
function PlaceOpt(GUIMenuOption O, float X, float Y, float W, float H, float CW)
{
	if ( O == None || W < 1 )
		return;
	O.bStandardized = false;
	O.bAutoSizeCaption = false;
	O.bSquare = false;
	O.bHeightFromComponent = false;
	O.CaptionWidth = 1.0 - CW / W;
	O.ComponentWidth = CW / W;
	O.ComponentJustification = TXTA_Right;
	Place(O, X, Y, W, H);
}

function float SwitchW(float H)
{
	return int(int(H * 0.72) * 1.9) + 1;
}

// РЁРёСЂРёРЅР° СЌР»РµРјРµРЅС‚Р° СЃРїСЂР°РІР° (РґРѕР»Рё РєРѕР»РѕРЅРєРё вЂ” РєР°Рє РІ РґРµРјРєРµ: СЃРїРёСЃРѕРє 170, РїРѕР»Р·СѓРЅРѕРє 120, С‡РёСЃР»Рѕ 110 РёР· 560).
function float CompWidth(GUIComponent Co, float ColW, float H)
{
	if ( moCheckBox(Co) != None )
		return SwitchW(H);
	if ( moSlider(Co) != None )
		return int(ColW * 0.30);
	if ( moNumericEdit(Co) != None || moFloatEdit(Co) != None )
		return int(FMax(ColW * 0.22, H * 3.4));
	return int(ColW * 0.36);
}

// Р’С‹СЃРѕС‚Р° РІРєР»Р°РґРєРё РґРѕ РїРѕРґРІР°Р»Р° РѕРєРЅР°: KF СЃР°Рј РїСЂРёР¶РёРјР°РµС‚ РїР°РЅРµР»Рё РїРѕРґ СЂСЏРґ РІРєР»Р°РґРѕРє Рё С‚СЏРЅРµС‚ РґРѕ РЅРёР·Р° СЌРєСЂР°РЅР°,
// РїРѕРґР»РѕР¶РєР° РІРєР»Р°РґРєРё Р·Р°РєСЂС‹РІР°Р»Р° РїРѕРґРІР°Р» СЃ РєРЅРѕРїРєР°РјРё В«РџРѕ СѓРјРѕР»С‡Р°РЅРёСЋ / РќР°Р·Р°РґВ».
function float TabH()
{
	local float H;

	H = T.ActualHeight();
	if ( L != None && L.Page != None && L.Page.t_Footer != None )
		H = FMin(H, L.Page.t_Footer.ActualTop() - T.ActualTop() - 2);
	return H;
}

function bool Shown(int i)
{
	return Items[i] != None && Items[i].bVisible && Items[i].MenuOwner != None;
}

// Р’С‹СЃРѕС‚Р° СЃС‚СЂРѕРєРё РІ РґРѕР»СЏС… РѕР±С‹С‡РЅРѕР№ (РєР°СЂС‚РёРЅРєР° С‚РµСЃС‚Р° РіР°РјРјС‹ СЃС‡РёС‚Р°РµС‚СЃСЏ РѕС‚РґРµР»СЊРЅРѕ вЂ” РїРѕ СЃРІРѕРёРј РїСЂРѕРїРѕСЂС†РёСЏРј, ImgH).
function float RowWeight(int i)
{
	if ( GUIImage(Items[i]) != None )
		return 0;
	return 1.0;
}

// РџСЂРѕРїРѕСЂС†РёРё РєР°СЂС‚РёРЅРєРё (РІС‹СЃРѕС‚Р° / С€РёСЂРёРЅР°) вЂ” С‚РµСЃС‚ РіР°РјРјС‹ Р±С‹Р» СЃРїР»СЋС‰РµРЅ РІ РїРѕР»РѕСЃСѓ, Р°РІС‚РѕСЂ: В«СЂР°РЅСЊС€Рµ Р±С‹Р»Рѕ Р»СѓС‡С€Рµ РІРёРґРЅРѕВ».
function float ImgAspect(GUIImage Im)
{
	if ( Im == None || Im.Image == None || Im.Image.MaterialUSize() <= 0 )
		return 0.5;
	return float(Im.Image.MaterialVSize()) / float(Im.Image.MaterialUSize());
}

function Layout(Canvas C)
{
	local float PL, PT, PW, PH, Pad, Gap, ColW, FW, Top, Bottom, SecGap, XL, Y, H, Room, Need0, Need1, CX, HintH, Img0, Img1;
	local int i, s, Col, Caps0, Caps1;
	local KFTab_Controls KC;

	if ( TabKind == 2 )
		return;

	if ( T == None || L == None )
		return;
	PL = T.ActualLeft();
	PT = T.ActualTop();
	PW = T.ActualWidth();
	PH = TabH();
	if ( PW < 64 || PH < 64 )
		return;

	FSm = L.F(C, "UT2SmallFont");
	C.Font = FSm;
	C.StrLen("Ag", XL, SmH);
	FBig = L.F(C, "UT2MenuFont");
	C.Font = FBig;
	C.StrLen("Ag", XL, BigH);

	Pad = int(PW * 0.022);
	Gap = int(PW * 0.03);
	ColW = int((PW - 2 * Pad - Gap) / 2);
	FW = 2 * ColW + Gap;
	Top = PT + int(Pad * 0.7);
	Bottom = PT + PH - int(Pad * 0.5);
	CapH = int(SmH * 2.1);
	SecGap = int(SmH * 1.1);

	// В«РЈРїСЂР°РІР»РµРЅРёРµВ»: С‚Р°Р±Р»РёС†Р° РЅР° РІСЃСЋ С€РёСЂРёРЅСѓ, РїРѕРґ РЅРµР№ РїРѕРґСЃРєР°Р·РєР°
	if ( TabKind == 4 )
	{
		KC = KFTab_Controls(T);
		HintH = int(SmH * 2.6);
		Place(KC.i_BG1, PL + Pad, Top, FW, Bottom - Top);
		Place(KC.lb_Binds, PL + Pad, Top, FW, Bottom - Top - HintH - 4);
		Place(KC.l_Hint, PL + Pad, Bottom - HintH, FW, HintH);
		return;
	}

	BoxW = 0;
	if ( Hud != None )
	{
		LayoutBox(PL + Pad, Top, FW);
		Top = BoxY + BoxH + SecGap;
	}

	// РІС‹СЃРѕС‚Р° СЃС‚СЂРѕРєРё: Р¶РµР»Р°РµРјР°СЏ РѕС‚ С€СЂРёС„С‚Р°, РЅРѕ С‡С‚РѕР±С‹ СЃР°РјР°СЏ РґР»РёРЅРЅР°СЏ РєРѕР»РѕРЅРєР° РІР»РµР·Р»Р°
	Need0 = 0;
	Need1 = 0;
	Caps0 = 0;
	Caps1 = 0;
	for ( s = 0; s < Secs.Length; s++ )
	{
		if ( SecCol[s] == 0 )
			Caps0++;
		else
			Caps1++;
	}
	for ( i = 0; i < Items.Length; i++ )
	{
		if ( !Shown(i) )
			continue;
		if ( SecCol[ItemSec[i]] == 0 )
			Need0 += RowWeight(i);
		else
			Need1 += RowWeight(i);
	}
	Room = Bottom - Top;
	// РєР°СЂС‚РёРЅРєРё: РїРѕ С€РёСЂРёРЅРµ РєРѕР»РѕРЅРєРё РІ СЃРІРѕРёС… РїСЂРѕРїРѕСЂС†РёСЏС…, РЅРѕ РЅРµ Р±РѕР»СЊС€Рµ 40% РІС‹СЃРѕС‚С‹
	ImgH = 0;
	for ( i = 0; i < Items.Length; i++ )
		if ( Shown(i) && GUIImage(Items[i]) != None )
			ImgH = FMax(ImgH, FMin(ColW * ImgAspect(GUIImage(Items[i])), Room * 0.3));
	Img0 = 0;
	Img1 = 0;
	for ( i = 0; i < Items.Length; i++ )
		if ( Shown(i) && GUIImage(Items[i]) != None )
		{
			if ( SecCol[ItemSec[i]] == 0 )
				Img0 += ImgH;
			else
				Img1 += ImgH;
		}
	RowH = int(BigH * 2.3);
	if ( Need0 > 0 )
		RowH = FMin(RowH, (Room - Img0 - Caps0 * CapH - (Caps0 - 1) * SecGap) / Need0);
	if ( Need1 > 0 )
		RowH = FMin(RowH, (Room - Img1 - Caps1 * CapH - (Caps1 - 1) * SecGap) / Need1);
	RowH = int(FMax(RowH, SmH * 1.08));   // 22 РїСѓРЅРєС‚Р° В«Р”РµС‚Р°Р»РёР·Р°С†РёРёВ» РґРѕР»Р¶РЅС‹ РІР»РµР·С‚СЊ РІ РѕРєРЅРѕ
	if ( RowH >= BigH * 1.38 )
	{
		FRow = FBig;
		RowFH = BigH;
	}
	else
	{
		FRow = FSm;
		RowFH = SmH;
	}
	CtrlH = int(FMin(RowFH * 1.6, RowH * 0.76));
	if ( CtrlH >= BigH * 1.3 )
	{
		FVal = FBig;
		ValH = BigH;
	}
	else
	{
		FVal = FSm;
		ValH = SmH;
	}

	SecX.Length = Secs.Length;
	SecY.Length = Secs.Length;
	SecW.Length = Secs.Length;
	SecH.Length = Secs.Length;
	RX.Length = Items.Length;
	RY.Length = Items.Length;
	RW.Length = Items.Length;
	RH.Length = Items.Length;
	RC.Length = Items.Length;

	for ( Col = 0; Col < 2; Col++ )
	{
		Y = Top;
		CX = PL + Pad + Col * (ColW + Gap);
		for ( s = 0; s < Secs.Length; s++ )
		{
			if ( SecCol[s] != Col )
				continue;
			SecX[s] = CX;
			SecY[s] = Y;
			SecW[s] = ColW;
			Y += CapH;
			for ( i = 0; i < Items.Length; i++ )
			{
				if ( ItemSec[i] != s )
					continue;
				if ( !Shown(i) )
				{
					RH[i] = 0;
					continue;
				}
				H = int(RowH * RowWeight(i));
				if ( GUIImage(Items[i]) != None )
					H = int(ImgH);
				PlaceItem(i, CX, Y, ColW, H);
				Y += H;
			}
			SecH[s] = Y - SecY[s];
			Place(Secs[s], CX, SecY[s], ColW, SecH[s]);
			Y += SecGap;
		}
	}
}

function PlaceItem(int i, float X, float Y, float W, float H)
{
	local GUIComponent Co;
	local float CW;

	RX[i] = X;
	RY[i] = Y;
	RW[i] = W;
	RH[i] = H;
	Co = Items[i];
	if ( GUIMenuOption(Co) != None )
	{
		CW = CompWidth(Co, W, CtrlH);
		RC[i] = CW;
		PlaceOpt(GUIMenuOption(Co), X, Y + int((H - CtrlH) / 2), W, CtrlH, CW);
	}
	else if ( GUIImage(Co) != None )
	{
		// РІ СЃРІРѕРёС… РїСЂРѕРїРѕСЂС†РёСЏС… РїРѕ С†РµРЅС‚СЂСѓ РєРѕР»РѕРЅРєРё, СЃ РЅРµР±РѕР»СЊС€РёРј РѕС‚СЃС‚СѓРїРѕРј СЃРІРµСЂС…Сѓ Рё СЃРЅРёР·Сѓ
		RC[i] = W;
		CW = FMin(W, (H - 8) / ImgAspect(GUIImage(Co)));
		Place(Co, X + int((W - CW) / 2), Y + 4, CW, H - 8);
	}
	else
	{
		RC[i] = W;
		Place(Co, X, Y, W, H);
	}
}

// Р‘Р»РѕРє ModernHUD РІРѕ РІРєР»Р°РґРєРµ В«РРЅС‚РµСЂС„РµР№СЃВ»: РЅР° РІСЃСЋ С€РёСЂРёРЅСѓ, С‚СЂРё СЃС‚СЂРѕРєРё (С†РІРµС‚ Р°РєС†РµРЅС‚Р°, РЅРѕРІС‹Р№ С…СѓРґ, РєРѕР»РµСЃРѕ РѕСЂСѓР¶РёСЏ).
function LayoutBox(float X, float Y, float W)
{
	local int i;
	local float Sq, SG, CW, CSq, CSG, CrossH;

	BoxX = X;
	BoxY = Y;
	BoxW = W;
	BoxPad = int(BigH * 0.8);
	BoxRowH = int(BigH + SmH * 1.2 + BigH * 1.1);
	BoxCtl = int(BigH * 1.6);
	BoxH = CapH + 3 * BoxRowH + int(SmH * 0.3);
	BoxColW = int(W / 2);
	Sq = int(FMin(BoxRowH * 0.50, (BoxColW - 3 * BoxPad) * 0.48 / 6));
	SG = int(Sq * 0.24);
	BoxSwW = 5 * Sq + 4 * SG;
	for ( i = 0; i < 5; i++ )
		if ( Hud.Sw[i] != None )
			Place(Hud.Sw[i], X + BoxColW - BoxPad - BoxSwW + i * (Sq + SG), Y + CapH + int((BoxRowH - Sq) / 2), Sq, Sq);
	CW = SwitchW(BoxCtl);
	PlaceOpt(Hud.ch_MHEnabled, X + BoxPad, Y + CapH + BoxRowH + int((BoxRowH - BoxCtl) / 2), BoxColW - 2 * BoxPad, BoxCtl, CW);
	PlaceOpt(Hud.ch_MHWheel, X + BoxPad, Y + CapH + 2 * BoxRowH + int((BoxRowH - BoxCtl) / 2), BoxColW - 2 * BoxPad, BoxCtl, CW);
	// The right column owns three rows; labels sit above each actual hitbox.
	CrossX = X + BoxColW + BoxPad;
	PreviewW = int(FMin(BoxRowH * 1.7, (W - BoxColW - 3 * BoxPad) * 0.30));
	PreviewX = X + W - BoxPad - PreviewW;
	PreviewY = Y + CapH + int((3 * BoxRowH - PreviewW - SmH * 1.6) / 2) + int(SmH * 1.6);
	CrossW = PreviewX - BoxPad - CrossX;
	CrossCtlY = int(SmH + SmH * 0.5);
	CrossH = FMin(BoxCtl, BoxRowH - CrossCtlY - SmH * 0.3);
	PlaceOpt(Hud.co_CrossShape, CrossX, Y + CapH + CrossCtlY, CrossW, CrossH, CrossW);
	PlaceOpt(Hud.sl_CrossSize, CrossX, Y + CapH + 2 * BoxRowH + CrossCtlY, CrossW, CrossH, CrossW);
	CSG = FMax(3, int(CrossW * 0.02));
	CSq = int(FMin(CrossH, (CrossW - 5 * CSG) / 6));
	for ( i = 0; i < 6; i++ )
		Place(Hud.CrossSw[i], CrossX + i * (CSq + CSG), Y + CapH + BoxRowH + CrossCtlY + int((CrossH - CSq) / 2), CSq, CSq);
	Place(Hud.CrossPreview, PreviewX, PreviewY, PreviewW, PreviewW);
}

// ======================================================================================================
// РћС‚СЂРёСЃРѕРІРєР°
// ======================================================================================================

function bool NoDraw(Canvas C)
{
	return true;
}

function bool SDraw(Canvas C)
{
	if ( T == None || L == None )
		return false;
	C.Style = 5; // STY_Alpha
	switch ( Mode )
	{
		case M_TAB:
			DrawTab(C);
			return false;
		case M_CHECK:
			DrawCheck(C);
			return true;
		case M_COMBO:
			DrawCombo(C);
			return false;
		case M_TEXT:
			DrawEdit(C, false);
			return true;
		case M_EDIT:
			DrawEdit(C, true);
			return true;
		case M_NUM:
			DrawNumBox(C);
			return false;
		case M_SPIN:
			DrawSpin(C);
			return true;
		case M_SLIDER:
			DrawSlider(C);
			return true;
		case M_HINT:
			DrawHint(C);
			return true;
	}
	return false;
}

// ---------- РїРѕРјРѕС‰РЅРёРєРё ----------

function Color Accent()
{
	return class'MHMainLook'.static.AccentColor();
}

// Р¦РІРµС‚ С‚РµРєСЃС‚Р° РЅР° Р·Р°Р»РёРІРєРµ Р°РєС†РµРЅС‚РѕРј: РЅР° СЃРІРµС‚Р»РѕРј Р°РєС†РµРЅС‚Рµ (Р¶С‘Р»С‚С‹Р№, Р±РµР»С‹Р№) вЂ” С‚С‘РјРЅС‹Р№.
function Color TextOn(Color A)
{
	if ( 0.299 * float(A.R) + 0.587 * float(A.G) + 0.114 * float(A.B) > 150 )
		return L.RGBA(18, 18, 20, 255);
	return L.RGBA(255, 255, 255, 255);
}

function bool IsHot(GUIComponent Co)
{
	return Co != None && (Co.MenuState == MSAT_Watched || Co.MenuState == MSAT_Focused || Co.MenuState == MSAT_Pressed);
}

// Р’С‹РєР»СЋС‡РµРЅ СЃР°Рј СЌР»РµРјРµРЅС‚ РёР»Рё РµРіРѕ РІР»Р°РґРµР»РµС† (РїСѓРЅРєС‚ KF, СЃРµРєС†РёСЏ В«Р”РµС‚Р°Р»РёР·Р°С†РёСЏВ» Р±РµР· РґРѕРї. РїР°СЂР°РјРµС‚СЂРѕРІ).
function bool IsOff(GUIComponent Co)
{
	local int k;

	for ( k = 0; k < 3 && Co != None; k++ )
	{
		if ( Co.MenuState == MSAT_Disabled )
			return true;
		Co = Co.MenuOwner;
	}
	return false;
}

function Font SmallF(Canvas C)
{
	if ( Tab != None && Tab.FSm != None )
		return Tab.FSm;
	return L.F(C, "UT2SmallFont");
}

// РЁСЂРёС„С‚ С‚РµРєСЃС‚Р° РІ РїРѕР»Рµ РІС‹СЃРѕС‚РѕР№ H: РєСЂСѓРїРЅС‹Р№, РµСЃР»Рё РІР»РµР·Р°РµС‚.
function Font ValF(Canvas C, float H)
{
	local float XL, YL;

	C.Font = L.F(C, "UT2MenuFont");
	C.StrLen("Ag", XL, YL);
	if ( YL <= H * 0.8 )
		return C.Font;
	return SmallF(C);
}

// РћР±СЂРµР·Р°С‚СЊ СЃС‚СЂРѕРєСѓ РґРѕ С€РёСЂРёРЅС‹ W (СЃ В«..В» РІ РєРѕРЅС†Рµ).
// Fit РґР»СЏ С‡СѓР¶РёС… (РїРѕРґРІР°Р» MHSettingsLook): С‚Рѕ Р¶Рµ, СЃС‚Р°С‚РёС‡РµСЃРєРё.
static function string FitS(Canvas C, string S, float W)
{
	local float XL, YL;
	local int Lo, Hi, K;

	C.StrLen(S, XL, YL);
	if ( XL <= W )
		return S;
	Lo = 0;
	Hi = Len(S);
	while ( Lo < Hi )
	{
		K = (Lo + Hi + 1) / 2;
		C.StrLen(Left(S, K) $ "..", XL, YL);
		if ( XL <= W )
			Lo = K;
		else
			Hi = K - 1;
	}
	return Left(S, Lo) $ "..";
}

function string Fit(Canvas C, string S, float W)
{
	local float XL, YL;
	local int Lo, Hi, K;

	C.StrLen(S, XL, YL);
	if ( XL <= W )
		return S;
	Lo = 0;
	Hi = Len(S);
	while ( Lo < Hi )
	{
		K = (Lo + Hi + 1) / 2;
		C.StrLen(Left(S, K) $ "..", XL, YL);
		if ( XL <= W )
			Lo = K;
		else
			Hi = K - 1;
	}
	return Left(S, Lo) $ "..";
}

// РҐРІРѕСЃС‚ СЃС‚СЂРѕРєРё, РІР»РµР·Р°СЋС‰РёР№ РІ W (РґР»СЏ РїРѕР»СЏ РІРІРѕРґР° РїСЂРё РЅР°Р±РѕСЂРµ).
function string FitTail(Canvas C, string S, float W)
{
	local float XL, YL;
	local int Lo, Hi, K;

	C.StrLen(S, XL, YL);
	if ( XL <= W )
		return S;
	Lo = 0;
	Hi = Len(S);
	while ( Lo < Hi )
	{
		K = (Lo + Hi + 1) / 2;
		C.StrLen(Right(S, K), XL, YL);
		if ( XL <= W )
			Lo = K;
		else
			Hi = K - 1;
	}
	return Right(S, Lo);
}

function float SpacedW(Canvas C, string S, float Sp)
{
	local int i;
	local float XL, YL, W;

	for ( i = 0; i < Len(S); i++ )
	{
		C.StrLen(Mid(S, i, 1), XL, YL);
		W += XL + Sp;
	}
	return W;
}

// РўРµРєСЃС‚ СЃ СЂР°Р·СЂСЏРґРєРѕР№ (РєР°Рє letter-spacing РІ РґРµРјРєРµ).
function DrawSpaced(Canvas C, string S, float X, float Y, float Sp)
{
	local int i;
	local string Ch;
	local float XL, YL;

	for ( i = 0; i < Len(S); i++ )
	{
		Ch = Mid(S, i, 1);
		C.SetPos(X, Y);
		C.DrawTextClipped(Ch);
		C.StrLen(Ch, XL, YL);
		X += XL + Sp;
	}
}

// РџРѕРґРїРёСЃСЊ СЃРµРєС†РёРё: РјРµР»РєРёРµ Р·Р°РіР»Р°РІРЅС‹Рµ СЃ СЂР°Р·СЂСЏРґРєРѕР№.
function DrawCap(Canvas C, string S, float X, float Y, Color Col, float MaxW)
{
	local float Sp, XL, YL;

	S = class'MHMainLook'.static.Upper(S);
	C.Font = SmallF(C);
	C.StrLen("A", XL, YL);
	Sp = FMax(1, int(YL * 0.14));
	if ( SpacedW(C, S, Sp) > MaxW )
	{
		Sp = 0;
		S = Fit(C, S, MaxW);
	}
	C.DrawColor = Col;
	DrawSpaced(C, S, X, Y, Sp);
}

// РџРѕРґРїРёСЃСЊ СЃС‚СЂРѕРєРё: С€СЂРёС„С‚ СЃС‚СЂРѕРєРё, РµСЃР»Рё РЅРµ РІР»РµР·Р°РµС‚ вЂ” РјРµР»РєРёР№, РµСЃР»Рё Рё С‚Р°Рє РЅРµ РІР»РµР·Р°РµС‚ вЂ” РѕР±СЂРµР·РєР°.
function DrawLabel(Canvas C, string S, float X, float Y, float H, float W, Color Col)
{
	local float XL, YL;

	if ( FRow != None )
		C.Font = FRow;
	else
		C.Font = SmallF(C);
	C.StrLen(S, XL, YL);
	if ( XL > W && C.Font != SmallF(C) )
	{
		C.Font = SmallF(C);
		C.StrLen(S, XL, YL);
	}
	if ( XL > W )
	{
		S = Fit(C, S, W);
		C.StrLen(S, XL, YL);
	}
	C.DrawColor = Col;
	C.SetPos(X, Y + int((H - YL) / 2));
	C.DrawTextClipped(S);
}

function string Stars(int N)
{
	local string S;
	local int i;

	for ( i = 0; i < N; i++ )
		S = S $ "*";
	return S;
}

// ---------- РІРєР»Р°РґРєР° ----------

function DrawTab(Canvas C)
{
	local int i, s;
	local string Cap;

	// РїРѕРґР»РѕР¶РєР° РїРѕРґ РїСѓРЅРєС‚Р°РјРё (РІ РґРµРјРєРµ РѕРєРЅРѕ РїРѕС‡С‚Рё РЅРµРїСЂРѕР·СЂР°С‡РЅРѕРµ)
	L.Rect(C, T.ActualLeft(), T.ActualTop(), T.ActualWidth(), TabH(), L.RGBA(10, 10, 12, 110));
	if ( Hud != None && BoxW > 0 )
		DrawBox(C, Accent());
	if ( TabKind == 4 )
		return;
	for ( s = 0; s < Secs.Length && s < SecH.Length; s++ )
	{
		if ( SecH[s] <= CapH )
			continue;
		Cap = SecCap[s];
		if ( Cap == "" && Secs[s] != None )
			Cap = Secs[s].Caption;
		if ( Cap != "" )
			DrawCap(C, Cap, SecX[s], SecY[s] + int((CapH - SmH) * 0.45), class'MHMainLook'.static.Tint(L.RGBA(140, 144, 150, 255)), SecW[s]);
	}
	for ( i = 0; i < Items.Length && i < RH.Length; i++ )
		if ( RH[i] > 0 && Shown(i) )
			DrawPanelRow(C, i);
}

// РЎС‚СЂРѕРєР° РїСѓРЅРєС‚Р°: РїРѕРґРїРёСЃСЊ СЃР»РµРІР°, С‚РѕРЅРєРёР№ СЂР°Р·РґРµР»РёС‚РµР»СЊ СЃРЅРёР·Сѓ, РїРѕРґСЃРІРµС‚РєР° РїРѕРґ РјС‹С€СЊСЋ.
function DrawPanelRow(Canvas C, int i)
{
	local GUIMenuOption O;
	local bool bOff, bHot;
	local Color Col;
	local string S;
	local float HY;

	L.Rect(C, RX[i], RY[i] + RH[i] - 1, RW[i], 1, L.RGBA(255, 255, 255, 18));
	O = GUIMenuOption(Items[i]);
	if ( O == None )
		return;
	bOff = O.MenuState == MSAT_Disabled;
	bHot = !bOff && (IsHot(O) || IsHot(O.MyComponent) || IsHot(O.MyLabel));
	if ( bHot )
	{
		L.Rect(C, RX[i] - 6, RY[i], RW[i] + 12, RH[i] - 1, L.RGBA(255, 255, 255, 7));
		L.HotHint = O.Hint;   // РїРѕРґСЃРєР°Р·РєР° Рє РїСѓРЅРєС‚Сѓ вЂ” РІ РїРѕРґРІР°Р»Рµ РѕРєРЅР°, РєР°Рє РІ РґРµРјРєРµ
	}
	if ( bOff )
		Col = L.RGBA(92, 96, 102, 255);
	else if ( bHot )
		Col = class'MHMainLook'.static.Tint(L.RGBA(255, 255, 255, 255));
	else
		Col = class'MHMainLook'.static.Tint(L.RGBA(226, 228, 231, 255));
	S = O.Caption;
	if ( O.MyLabel != None && O.MyLabel.Caption != "" )
		S = O.MyLabel.Caption;
	// РєР°Рє РІ РґРµРјРєРµ: РїРѕРґ РїРѕРґРїРёСЃСЊСЋ РјРµР»РєРѕ вЂ” РїРѕСЏСЃРЅРµРЅРёРµ KF (Hint), РµСЃР»Рё СЃС‚СЂРѕРєР° РІРјРµС‰Р°РµС‚ РґРІРµ СЃС‚СЂРѕРєРё С‚РµРєСЃС‚Р°
	if ( O.Hint != "" && FSm != None && RH[i] >= RowFH + SmH * 1.05 + 6 )
	{
		HY = RY[i] + int((RH[i] - RowFH - SmH * 1.05) / 2);
		DrawLabel(C, S, RX[i], HY, RowFH, RW[i] - RC[i] - RowFH * 0.8, Col);
		C.Font = FSm;
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(124, 127, 134, 255));
		if ( bOff )
			C.DrawColor = L.RGBA(78, 80, 86, 255);
		C.SetPos(RX[i], HY + RowFH + int(SmH * 0.05));
		C.DrawTextClipped(Fit(C, O.Hint, RW[i] - RC[i] - RowFH * 0.8));
		return;
	}
	DrawLabel(C, S, RX[i], RY[i], RH[i], RW[i] - RC[i] - RowFH * 0.8, Col);
}

// Р‘Р»РѕРє ModernHUD (.mhbox): СЂР°РјРєР° Р°РєС†РµРЅС‚Р°, СЃРІРµСЂС…Сѓ РїРѕРґРєСЂР°СЃРєР° Р°РєС†РµРЅС‚РѕРј, РіР°СЃРЅСѓС‰Р°СЏ РІРЅРёР·; РїРѕРґРїРёСЃРё СЃС‚СЂРѕРє Рё РїРѕСЏСЃРЅРµРЅРёСЏ.
function DrawBox(Canvas C, Color A)
{
	local int k, r;
	local float Y, TY, Avail, XL, YL;
	local string S1, S2;

	for ( k = 0; k < 12; k++ )
		L.Rect(C, BoxX, BoxY + int(BoxH * k / 12), BoxW, int(BoxH / 12) + 1,
			L.RGBA(A.R, A.G, A.B, int(FMax(0, 42 * (1 - float(k) / 8.4)))));
	L.Frame(C, BoxX, BoxY, BoxW, BoxH, A);
	DrawCap(C, BoxCap, BoxX + BoxPad, BoxY + int((CapH - SmH) * 0.55), L.Mix(A, L.RGBA(255, 255, 255, 255), 0.3), BoxW - 2 * BoxPad);
	L.Rect(C, BoxX + BoxColW, BoxY + CapH, 1, BoxH - CapH - BoxPad * 0.5, L.RGBA(255, 255, 255, 24));
	for ( r = 0; r < 3; r++ )
	{
		Y = BoxY + CapH + r * BoxRowH;
		if ( r == 0 )
		{
			S1 = AccentText;
			S2 = "";
			if ( Hud.l_Note != None )
				S2 = Hud.l_Note.Caption;
			Avail = BoxColW - 3 * BoxPad - BoxSwW;
		}
		else
		{
			S1 = "";
			S2 = "";
			if ( r == 1 && Hud.ch_MHEnabled != None )
			{
				S1 = Hud.ch_MHEnabled.Caption;
				S2 = Hud.ch_MHEnabled.Hint;
			}
			if ( r == 2 && Hud.ch_MHWheel != None )
			{
				S1 = Hud.ch_MHWheel.Caption;
				S2 = Hud.ch_MHWheel.Hint;
			}
			Avail = BoxColW - 3 * BoxPad - SwitchW(BoxCtl);
		}
		if ( r < 2 )
			L.Rect(C, BoxX + BoxPad, Y + BoxRowH - 1, BoxColW - 2 * BoxPad, 1, L.RGBA(255, 255, 255, 18));
		TY = Y + int((BoxRowH - BigH - SmH * 1.15) / 2);
		C.Font = FBig;
		S1 = Fit(C, S1, Avail);
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(232, 234, 236, 255));
		C.SetPos(BoxX + BoxPad, TY);
		C.DrawTextClipped(S1);
		if ( S2 != "" )
		{
			C.Font = FSm;
			S2 = Fit(C, S2, Avail);
			C.StrLen(S2, XL, YL);
			C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(140, 144, 150, 255));
			C.SetPos(BoxX + BoxPad, TY + BigH + SmH * 0.15);
			C.DrawTextClipped(S2);
		}
		C.Font = FSm;
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(232, 234, 236, 255));
		if ( r == 0 )
			S1 = Hud.CrossShapeText;
		else if ( r == 1 )
			S1 = Hud.CrossColorText;
		else
			S1 = Hud.CrossSizeText $ ": " $ Clamp(class'MHCrosshair'.default.Size, 1, 12);
		C.SetPos(CrossX, Y + int(SmH * 0.15));
		C.DrawTextClipped(Fit(C, S1, CrossW));
	}
	C.Font = FSm;
	C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(140, 144, 150, 255));
	S1 = Fit(C, Hud.CrossPreviewText, PreviewW);
	C.StrLen(S1, XL, YL);
	C.SetPos(PreviewX + int((PreviewW - XL) / 2), PreviewY - int(SmH * 1.6));
	C.DrawTextClipped(S1);
}

// ---------- СЌР»РµРјРµРЅС‚С‹ ----------

// РџРµСЂРµРєР»СЋС‡Р°С‚РµР»СЊ (.sw): РґРѕСЂРѕР¶РєР° 1.9:1 РїСЂРёР¶Р°С‚Р° РІРїСЂР°РІРѕ, РІРєР»СЋС‡С‘РЅРЅС‹Р№ вЂ” РїРѕРґРєСЂР°СЃРєР° Рё СЂР°РјРєР° Р°РєС†РµРЅС‚РѕРј, Р±РµРіСѓРЅРѕРє СЃРїСЂР°РІР°.
function DrawCheck(Canvas C)
{
	local GUICheckBoxButton B;
	local float X, Y, W, H, TW, TH, K;
	local bool bOn, bHot, bOff;
	local Color A;

	B = GUICheckBoxButton(T);
	if ( B == None )
		return;
	A = Accent();
	X = B.ActualLeft();
	Y = B.ActualTop();
	W = B.ActualWidth();
	H = B.ActualHeight();
	TH = int(FMin(H * 0.72, W / 1.9));
	TW = int(TH * 1.9);
	X = int(X + W - TW);
	Y = int(Y + (H - TH) / 2);
	bOn = B.bChecked;
	bOff = IsOff(B);
	bHot = !bOff && (IsHot(B) || IsHot(B.MenuOwner));
	L.Rect(C, X, Y, TW, TH, L.RGBA(26, 26, 29, 255));
	if ( bOn )
	{
		L.Rect(C, X, Y, TW, TH, L.RGBA(A.R, A.G, A.B, 48));
		L.Frame(C, X, Y, TW, TH, A);
	}
	else if ( bHot )
		L.Frame(C, X, Y, TW, TH, L.RGBA(255, 255, 255, 90));
	else
		L.Frame(C, X, Y, TW, TH, L.RGBA(255, 255, 255, 36));
	K = FMax(2, int(TH * 0.18));
	if ( bOn )
		L.Rect(C, X + TW - TH + K, Y + K, TH - 2 * K, TH - 2 * K, L.Mix(A, L.RGBA(255, 255, 255, 255), 0.3));
	else if ( bHot )
		L.Rect(C, X + K, Y + K, TH - 2 * K, TH - 2 * K, L.RGBA(190, 192, 198, 255));
	else
		L.Rect(C, X + K, Y + K, TH - 2 * K, TH - 2 * K, L.RGBA(140, 144, 150, 255));
	if ( bOff )
		L.Rect(C, X, Y, TW, TH, L.RGBA(10, 10, 12, 150));
}

// Р’С‹РїР°РґР°СЋС‰РёР№ СЃРїРёСЃРѕРє (.dd): С‚С‘РјРЅРѕРµ РїРѕР»Рµ СЃ СЂР°РјРєРѕР№, СЃРїСЂР°РІР° СЃС‚СЂРµР»РєР° РІРЅРёР·. РўРµРєСЃС‚ СЂРёСЃСѓРµС‚ M_TEXT, СЃС‚СЂРѕРєРё СЃРїРёСЃРєР° вЂ” M_ITEM.
function DrawCombo(Canvas C)
{
	local GUIComboBox CB;
	local float X, Y, W, H, BX, BW, CX, CY, A2;
	local int k;
	local bool bOff, bHot;
	local Color Col;

	CB = GUIComboBox(T);
	if ( CB == None )
		return;
	X = CB.ActualLeft();
	Y = CB.ActualTop();
	W = CB.ActualWidth();
	H = CB.ActualHeight();
	bOff = IsOff(CB);
	bHot = !bOff && (IsHot(CB) || IsHot(CB.Edit) || IsHot(CB.MyShowListBtn) || (CB.MyListBox != None && CB.MyListBox.bVisible));
	L.Rect(C, X, Y, W, H, L.RGBA(18, 18, 21, 245));
	if ( bOff )
		L.Frame(C, X, Y, W, H, L.RGBA(255, 255, 255, 16));
	else if ( bHot )
		L.Frame(C, X, Y, W, H, Accent());
	else
		L.Frame(C, X, Y, W, H, L.RGBA(255, 255, 255, 36));
	if ( CB.MyShowListBtn != None && CB.MyShowListBtn.ActualWidth() > 2 )
	{
		BX = CB.MyShowListBtn.ActualLeft();
		BW = CB.MyShowListBtn.ActualWidth();
	}
	else
	{
		BW = H;
		BX = X + W - H;
	}
	if ( bOff )
		Col = L.RGBA(80, 84, 90, 255);
	else if ( bHot )
		Col = class'MHMainLook'.static.Tint(L.RGBA(230, 232, 234, 255));
	else
		Col = class'MHMainLook'.static.Tint(L.RGBA(140, 144, 150, 255));
	A2 = int(FMax(2, H * 0.14));
	CX = int(BX + BW / 2);
	CY = int(Y + (H - A2) / 2);
	for ( k = 0; k < A2; k++ )
		L.Rect(C, CX - (A2 - k), CY + k, 2 * (A2 - k), 1, Col);
}

// РўРµРєСЃС‚ РїРѕР»СЏ (РІС‹РїР°РґР°СЋС‰РёР№ СЃРїРёСЃРѕРє, С‡РёСЃР»Рѕ, РІРІРѕРґ): СЃР»РµРІР° СЃ РѕС‚СЃС‚СѓРїРѕРј, РїСЂРё РЅР°Р±РѕСЂРµ вЂ” С…РІРѕСЃС‚ СЃС‚СЂРѕРєРё Рё РєСѓСЂСЃРѕСЂ.
function DrawEdit(Canvas C, bool bBox)
{
	local GUIEditBox E;
	local float X, Y, W, H, Pd, XL, YL, CX;
	local bool bOff, bFoc, bHot;
	local string S, Pre;
	local Color A;

	E = GUIEditBox(T);
	if ( E == None || !E.bVisible )
		return;
	A = Accent();
	X = E.ActualLeft();
	Y = E.ActualTop();
	W = E.ActualWidth();
	H = E.ActualHeight();
	bOff = IsOff(E);
	bFoc = !bOff && !E.bReadOnly && E.MenuState == MSAT_Focused;
	bHot = !bOff && (bFoc || IsHot(E));
	if ( bBox )
	{
		L.Rect(C, X, Y, W, H, L.RGBA(26, 26, 29, 245));
		if ( bOff )
			L.Frame(C, X, Y, W, H, L.RGBA(255, 255, 255, 16));
		else if ( bHot )
			L.Frame(C, X, Y, W, H, A);
		else
			L.Frame(C, X, Y, W, H, L.RGBA(255, 255, 255, 36));
	}
	S = E.TextStr;
	if ( E.bMaskText )
		S = Stars(Len(S));
	Pd = int(FMax(4, H * 0.3));
	C.Font = ValF(C, H);
	C.StrLen("Ag", XL, YL);
	if ( bFoc )
	{
		Pre = Left(S, E.CaretPos);
		C.StrLen(Pre, XL, YL);
		if ( XL > W - 2 * Pd )
		{
			// РєСѓСЂСЃРѕСЂ Р·Р° РєСЂР°РµРј вЂ” РїРѕРєР°Р·С‹РІР°РµРј С…РІРѕСЃС‚ РґРѕ РєСѓСЂСЃРѕСЂР°
			S = FitTail(C, Pre, W - 2 * Pd - 2);
			Pre = S;
		}
		else
			S = Fit(C, S, W - 2 * Pd);
		C.StrLen(Pre, CX, YL);
		if ( E.bAllSelected && S != "" )
		{
			C.StrLen(S, XL, YL);
			L.Rect(C, X + Pd - 1, Y + int((H - YL) / 2), XL + 2, YL, L.RGBA(A.R, A.G, A.B, 70));
		}
	}
	else
		S = Fit(C, S, W - 2 * Pd);
	C.StrLen("Ag", XL, YL);
	if ( bOff )
		C.DrawColor = L.RGBA(92, 96, 102, 255);
	else
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(232, 234, 236, 255));
	C.SetPos(X + Pd, Y + int((H - YL) / 2));
	C.DrawTextClipped(S);
	if ( bFoc )
		L.Rect(C, X + Pd + CX, Y + int((H - YL) / 2), 1, YL, L.RGBA(240, 241, 244, 255));
}

// Р§РёСЃР»РѕРІРѕРµ РїРѕР»Рµ (.num): С‚С‘РјРЅРѕРµ РїРѕР»Рµ СЃ СЂР°РјРєРѕР№. РўРµРєСЃС‚ вЂ” M_TEXT, В«в€’ +В» вЂ” M_SPIN.
function DrawNumBox(Canvas C)
{
	local float X, Y, W, H;
	local bool bOff, bHot;
	local GUIComponent Ed, Sp;

	X = T.ActualLeft();
	Y = T.ActualTop();
	W = T.ActualWidth();
	H = T.ActualHeight();
	if ( GUINumericEdit(T) != None )
	{
		Ed = GUINumericEdit(T).MyEditBox;
		Sp = GUINumericEdit(T).MySpinner;
	}
	else if ( GUIFloatEdit(T) != None )
	{
		Ed = GUIFloatEdit(T).MyEditBox;
		Sp = GUIFloatEdit(T).MySpinner;
	}
	bOff = IsOff(T);
	bHot = !bOff && (IsHot(T) || IsHot(Ed) || IsHot(Sp));
	L.Rect(C, X, Y, W, H, L.RGBA(26, 26, 29, 245));
	if ( bOff )
		L.Frame(C, X, Y, W, H, L.RGBA(255, 255, 255, 16));
	else if ( bHot )
		L.Frame(C, X, Y, W, H, Accent());
	else
		L.Frame(C, X, Y, W, H, L.RGBA(255, 255, 255, 36));
}

// В«в€’ +В»: Р»РµРІР°СЏ РїРѕР»РѕРІРёРЅР° РєРЅРѕРїРєРё вЂ” РјРёРЅСѓСЃ, РїСЂР°РІР°СЏ вЂ” РїР»СЋСЃ (С‰РµР»С‡РѕРє СЂР°Р·Р±РёСЂР°РµС‚ SClick).
function DrawSpin(Canvas C)
{
	local float X, Y, W, H, S, Th, CX1, CX2, CY;
	local bool bOff, bHot, bRight;
	local Color Col1, Col2, Dim, Lit;

	X = T.ActualLeft();
	Y = T.ActualTop();
	W = T.ActualWidth();
	H = T.ActualHeight();
	bOff = IsOff(T);
	bHot = !bOff && IsHot(T);
	bRight = T.Controller != None && T.Controller.MouseX >= X + W / 2;
	L.Rect(C, X, Y + int(H * 0.22), 1, int(H * 0.56), L.RGBA(255, 255, 255, 30));
	if ( bOff )
		Dim = L.RGBA(80, 84, 90, 255);
	else
		Dim = L.RGBA(140, 144, 150, 255);
	Lit = L.RGBA(240, 241, 244, 255);
	Col1 = Dim;
	Col2 = Dim;
	if ( bHot && !bRight )
		Col1 = Lit;
	if ( bHot && bRight )
		Col2 = Lit;
	S = int(FMax(3, H * 0.15));
	Th = int(FMax(1, H / 15));
	CX1 = int(X + W * 0.3);
	CX2 = int(X + W * 0.72);
	CY = int(Y + H / 2);
	L.Rect(C, CX1 - S, CY - int(Th / 2), 2 * S, Th, Col1);
	L.Rect(C, CX2 - S, CY - int(Th / 2), 2 * S, Th, Col2);
	L.Rect(C, CX2 - int(Th / 2), CY - S, Th, 2 * S, Col2);
}

function bool SClick(GUIComponent Sender)
{
	local GUISpinnerButton B;

	B = GUISpinnerButton(T);
	if ( B == None || B.Controller == None )
		return false;
	if ( B.Controller.MouseX < B.ActualLeft() + B.ActualWidth() / 2 )
		return B.OnMinusClick(B);
	return B.OnPlusClick(B);
}

// РџРѕР»Р·СѓРЅРѕРє (.range): С‚РѕРЅРєР°СЏ РґРѕСЂРѕР¶РєР°, Р·Р°Р»РёРІРєР° Р°РєС†РµРЅС‚РѕРј РґРѕ РїРѕР»Р·СѓРЅРєР°, РєРІР°РґСЂР°С‚РЅС‹Р№ РїРѕР»Р·СѓРЅРѕРє. MarkerWidth = С€РёСЂРёРЅР°
// РїРѕР»Р·СѓРЅРєР°, С‡С‚РѕР±С‹ РјС‹С€СЊ (GUISlider.InternalCapturedMouseMove) РїРѕРїР°РґР°Р»Р° С‚СѓРґР° Р¶Рµ, РіРґРµ РѕРЅ РЅР°СЂРёСЃРѕРІР°РЅ.
function DrawSlider(Canvas C)
{
	local GUISlider S;
	local float X, Y, W, H, K, Th, Pc, KX, TY;
	local bool bOff, bHot;
	local Color A;

	S = GUISlider(T);
	if ( S == None )
		return;
	A = Accent();
	X = S.ActualLeft();
	Y = S.ActualTop();
	W = S.ActualWidth();
	H = S.ActualHeight();
	bOff = IsOff(S);
	bHot = !bOff && IsHot(S);
	K = int(FMax(8, H * 0.42));
	S.MarkerWidth = K;
	Th = int(FMax(2, H * 0.1));
	Pc = 0;
	if ( S.MaxValue != S.MinValue )
		Pc = FClamp((S.Value - S.MinValue) / (S.MaxValue - S.MinValue), 0, 1);
	KX = int(X + (W - K) * Pc);
	TY = int(Y + (H - Th) / 2);
	L.Rect(C, X, TY, W, Th, L.RGBA(255, 255, 255, 26));
	if ( bOff )
		L.Rect(C, X, TY, KX + K / 2 - X, Th, L.RGBA(90, 92, 98, 255));
	else
		L.Rect(C, X, TY, KX + K / 2 - X, Th, A);
	if ( bOff )
		L.Rect(C, KX, int(Y + (H - K) / 2), K, K, L.RGBA(110, 112, 118, 255));
	else if ( bHot )
		L.Rect(C, KX, int(Y + (H - K) / 2), K, K, L.RGBA(255, 255, 255, 255));
	else
		L.Rect(C, KX, int(Y + (H - K) / 2), K, K, L.RGBA(230, 232, 234, 255));
}

// РџРѕРґСЃРєР°Р·РєР° В«РЈРїСЂР°РІР»РµРЅРёСЏВ»: РјРµР»РєРѕ, РїСЂРёРіР»СѓС€С‘РЅРЅРѕ, РїРѕ С†РµРЅС‚СЂСѓ, РґРѕ РґРІСѓС… СЃС‚СЂРѕРє.
function DrawHint(Canvas C)
{
	local GUILabel Lb;
	local float X, Y, W, H, XL, YL, Y0;
	local string S, A1, A2, Word, Try;
	local int i, n;

	Lb = GUILabel(T);
	if ( Lb == None || Lb.Caption == "" )
		return;
	X = Lb.ActualLeft();
	Y = Lb.ActualTop();
	W = Lb.ActualWidth();
	H = Lb.ActualHeight();
	C.Font = SmallF(C);
	S = Lb.Caption;
	// РїРµСЂРµРЅРѕСЃ РїРѕ СЃР»РѕРІР°Рј
	while ( S != "" && n < 200 )
	{
		n++;
		i = InStr(S, " ");
		if ( i < 0 )
		{
			Word = S;
			S = "";
		}
		else
		{
			Word = Left(S, i);
			S = Mid(S, i + 1);
		}
		if ( A1 == "" )
			Try = Word;
		else
			Try = A1 $ " " $ Word;
		C.StrLen(Try, XL, YL);
		if ( XL <= W || A1 == "" )
			A1 = Try;
		else
		{
			A2 = Word;
			if ( S != "" )
				A2 = A2 $ " " $ S;
			break;
		}
	}
	A1 = Fit(C, A1, W);
	A2 = Fit(C, A2, W);
	C.StrLen("Ag", XL, YL);
	if ( A2 == "" )
		Y0 = Y + int((H - YL) / 2);
	else
		Y0 = Y + int((H - 2 * YL) / 2);
	C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(150, 152, 158, 255));
	C.StrLen(A1, XL, YL);
	C.SetPos(X + int((W - XL) / 2), Y0);
	C.DrawTextClipped(A1);
	if ( A2 != "" )
	{
		C.StrLen(A2, XL, YL);
		C.SetPos(X + int((W - XL) / 2), Y0 + YL);
		C.DrawTextClipped(A2);
	}
}

// ---------- СЃС‚СЂРѕРєРё СЃРїРёСЃРєРѕРІ ----------

function SDrawItem(Canvas C, int Item, float X, float Y, float W, float HT, bool bSelected, bool bPending)
{
	if ( T == None || L == None )
		return;
	C.Style = 5;
	if ( Mode == M_BIND )
		DrawBind(C, Item, X, Y, W, HT, bSelected);
	else
		DrawListItem(C, Item, X, Y, W, HT, bSelected);
}

// РЎС‚СЂРѕРєР° РІС‹РїР°РґР°СЋС‰РµРіРѕ СЃРїРёСЃРєР°: С‚С‘РјРЅС‹Р№ С„РѕРЅ, РІС‹Р±СЂР°РЅРЅР°СЏ вЂ” РїРѕРґРєСЂР°СЃРєР° Р°РєС†РµРЅС‚РѕРј Рё РїРѕР»РѕСЃР° СЃР»РµРІР° (С‚РµРєСЃС‚ СЃРІРµС‚Р»С‹Р№ РЅР° С‚С‘РјРЅРѕРј).
function DrawListItem(Canvas C, int Item, float X, float Y, float W, float HT, bool bSel)
{
	local GUIList Li;
	local Color A;
	local string S;
	local float XL, YL;

	Li = GUIList(T);
	if ( Li == None || Item < 0 || Item >= Li.Elements.Length )
		return;
	A = Accent();
	L.Rect(C, X, Y, W, HT, L.RGBA(20, 20, 23, 250));
	if ( bSel )
	{
		L.Rect(C, X, Y, W, HT, L.RGBA(A.R, A.G, A.B, 50));
		L.Rect(C, X, Y, 2, HT, A);
	}
	C.Font = ValF(C, HT);
	S = Fit(C, Li.Elements[Item].Item, W - 14);
	C.StrLen(S, XL, YL);
	if ( bSel )
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(255, 255, 255, 255));
	else
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(205, 207, 212, 255));
	C.SetPos(X + 8, Y + int((HT - YL) / 2));
	C.DrawTextClipped(S);
}

function float SItemH(Canvas C)
{
	local float XL, YL, SY;

	C.Font = L.F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, SY);
	C.Font = L.F(C, "UT2MenuFont");
	C.StrLen("Ag", XL, YL);
	return int(FMax(SY * 2.0, YL * 1.6));
}

// РЎС‚СЂРѕРєР° С‚Р°Р±Р»РёС†С‹ РєР»Р°РІРёС€ (.keys): СЂР°Р·РґРµР» вЂ” Р·Р°РіР»Р°РІРЅС‹РјРё С†РІРµС‚РѕРј Р°РєС†РµРЅС‚Р° СЃ Р»РёРЅРёРµР№; РґРµР№СЃС‚РІРёРµ вЂ” СЃР»РµРІР°, РєР»Р°РІРёС€Рё вЂ”
// В«РєР»Р°РІРёС€Р°РјРёВ» РїРѕ С†РµРЅС‚СЂСѓ СЃРІРѕРёС… РєРѕР»РѕРЅРѕРє. РћР¶РёРґР°РЅРёРµ РЅРѕРІРѕР№ РєР»Р°РІРёС€Рё вЂ” РєР»Р°РІРёС€Р° Р·Р°Р»РёС‚Р° Р°РєС†РµРЅС‚РѕРј (С‚РµРєСЃС‚ РєРѕРЅС‚СЂР°СЃС‚РЅС‹Р№).
function DrawBind(Canvas C, int Item, float X, float Y, float W, float HT, bool bSel)
{
	local KFTab_Controls KC;
	local GUIMultiColumnList Li;
	local int Idx, n;
	local float CL, CW, XL, YL;
	local Color A;
	local string S;

	Li = GUIMultiColumnList(T);
	if ( Li == None || Tab == None || Item < 0 || Item >= Li.SortData.Length )
		return;
	KC = KFTab_Controls(Tab.T);
	if ( KC == None )
		return;
	Idx = Li.SortData[Item].SortItem;
	if ( !KC.ValidBindIndex(Idx) )
		return;
	A = Accent();

	if ( KC.Bindings[Idx].bIsSectionLabel )
	{
		Li.GetCellLeftWidth(0, CL, CW);
		C.Font = SmallF(C);
		C.StrLen("A", XL, YL);
		DrawCap(C, KC.Bindings[Idx].KeyLabel, CL + 6, Y + HT - YL - int(HT * 0.18),
			L.Mix(A, L.RGBA(255, 255, 255, 255), 0.25), W - 12);
		L.Rect(C, X, Y + HT - 1, W, 1, L.RGBA(255, 255, 255, 34));
		return;
	}

	if ( KC.bPendingRawInput )
		bSel = Idx - Li.Top == KC.NewIndex;
	if ( bSel )
	{
		L.Rect(C, X, Y, W, HT, L.RGBA(255, 255, 255, 12));
		L.Rect(C, X, Y, 2, HT, A);
	}
	L.Rect(C, X, Y + HT - 1, W, 1, L.RGBA(255, 255, 255, 16));

	Li.GetCellLeftWidth(0, CL, CW);
	C.Font = ValF(C, HT);
	S = Fit(C, KC.Bindings[Idx].KeyLabel, CW - 16);
	C.StrLen(S, XL, YL);
	if ( bSel )
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(255, 255, 255, 255));
	else
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(222, 224, 228, 255));
	C.SetPos(CL + 10, Y + int((HT - YL) / 2));
	C.DrawTextClipped(S);

	for ( n = 0; n < 2; n++ )
	{
		Li.GetCellLeftWidth(n + 1, CL, CW);
		if ( CW < 8 )
			continue;
		DrawChip(C, KC.GetCurrentKeyBind(Idx, n), CL, Y, CW, HT,
			KC.bPendingRawInput && bSel && KC.NewSubIndex == n, A);
	}
}

// В«РљР»Р°РІРёС€Р°В»: СЂР°РјРєР° Рё С‚С‘РјРЅС‹Р№ С„РѕРЅ РїРѕ С†РµРЅС‚СЂСѓ СЏС‡РµР№РєРё.
function DrawChip(Canvas C, string S, float X, float Y, float W, float HT, bool bPend, Color A)
{
	local float XL, YL, CW, CH, CX, CY;

	if ( bPend )
		S = PendText;
	if ( S == "" )
		return;
	C.Font = SmallF(C);
	S = Fit(C, S, W - 16);
	C.StrLen(S, XL, YL);
	CW = int(XL + YL * 0.9);
	CH = int(FMin(HT - 4, YL * 1.45));
	CX = int(X + (W - CW) / 2);
	CY = int(Y + (HT - CH) / 2);
	if ( bPend )
	{
		L.Rect(C, CX, CY, CW, CH, A);
		C.DrawColor = TextOn(A);
	}
	else
	{
		L.Rect(C, CX, CY, CW, CH, L.RGBA(26, 26, 29, 255));
		L.Frame(C, CX, CY, CW, CH, L.RGBA(255, 255, 255, 40));
		C.DrawColor = class'MHMainLook'.static.Tint(L.RGBA(232, 234, 236, 255));
	}
	C.SetPos(CX + int((CW - XL) / 2), CY + int((CH - YL) / 2));
	C.DrawTextClipped(S);
}

defaultproperties
{
	AccentText="Р¦РІРµС‚ Р°РєС†РµРЅС‚Р°"
	BoxCap="РћС„РѕСЂРјР»РµРЅРёРµ ModernHUD"
	HudCapR="РЎРѕРѕР±С‰РµРЅРёСЏ Рё РіСЂР°С„РёРєР°"
	PendText="РќР°Р¶РјРёС‚Рµ РєР»Р°РІРёС€Сѓ"
}
