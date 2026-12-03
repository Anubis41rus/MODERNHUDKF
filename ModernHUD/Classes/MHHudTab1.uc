// Вкладка «Интерфейс» окна «Параметры» (KFSettingsPage): ванильная KFHudSettings + блок «Оформление ModernHUD»
// в правой секции под ползунком прозрачности (было внизу, 0.80 — не влезало): 5 квадратиков акцента меню, «Новый худ», «Колесо оружия».
// Подключается правкой KFGUI.u: KFSettingsPage.PanelClass "KFGUI.KFHUDSettings" -> "ModernHUD.MHHudTab1"
// (та же длина, размер пакета не меняется; HUD\tools\menu_style_patch.py --tab).
// Выбор пишется в ModernHUD.ini ([ModernHUD.MHMenu] Accent) и применяется сразу: окна меню — MHAccent (подмена
// картинок стилей на текстуры нужного цвета из ModernHUD.u), главное меню, лобби и худ читают акцент каждый кадр.
// Имя класса — ровно 9 символов (MHHudTab1): от этого зависит длина строки в KFGUI.u.
class MHHudTab1 extends KFHudSettings;

var GUILabel l_Title, l_Note;
var MHAccentSwatch Sw[5];
var moCheckBox ch_MHEnabled, ch_MHWheel;
var moComboBox co_CrossShape;
var moSlider sl_CrossSize;
var MHAccentSwatch CrossSw[6];
var MHCrosshairPreview CrossPreview;
var Color CrossColors[6];
var string CrossHints[6], CrossShapes[3];
var string CrossShapeText, CrossColorText, CrossSizeText, CrossPreviewText;
var string CrossShapeHint, CrossSizeHint;
var bool bCrosshairInit;

var string AccentNames[5];
var Color AccentColors[5];
var string AccentHints[5];
var string TitleText, NoteText, EnabledText, EnabledHint, WheelText, WheelHint;
var float BlockLeft, BlockTop;

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	local int i;

	Super.InitComponent(MyController, MyOwner);

	l_Title = GUILabel(AddComponent("XInterface.GUILabel"));
	Place(l_Title, BlockLeft, BlockTop, 0.38, 0.035);
	l_Title.Caption = TitleText;
	l_Title.TextFont = "UT2SmallFont";

	for ( i = 0; i < 5; i++ )
	{
		Sw[i] = MHAccentSwatch(AddComponent("ModernHUD.MHAccentSwatch"));
		Place(Sw[i], BlockLeft + i * 0.058, BlockTop + 0.05, 0.044, 0.066);
		Sw[i].SwColor = AccentColors[i];
		Sw[i].Index = i;
		Sw[i].SetHint(AccentHints[i]);
		Sw[i].OnClick = SwatchClick;
	}

	l_Note = GUILabel(AddComponent("XInterface.GUILabel"));
	Place(l_Note, BlockLeft, BlockTop + 0.125, 0.38, 0.035);
	l_Note.Caption = NoteText;
	l_Note.TextFont = "UT2SmallFont";
	l_Note.TextColor = class'Canvas'.static.MakeColor(140, 140, 146);

	ch_MHEnabled = moCheckBox(AddComponent("XInterface.moCheckBox"));
	Place(ch_MHEnabled, BlockLeft, BlockTop + 0.19, 0.36, 0.04);
	ch_MHEnabled.SetCaption(EnabledText);
	ch_MHEnabled.SetHint(EnabledHint);
	ch_MHEnabled.Checked(class'MHOverlay'.default.bEnabled);
	ch_MHEnabled.OnChange = MHChange;

	ch_MHWheel = moCheckBox(AddComponent("XInterface.moCheckBox"));
	Place(ch_MHWheel, BlockLeft, BlockTop + 0.245, 0.36, 0.04);
	ch_MHWheel.SetCaption(WheelText);
	ch_MHWheel.SetHint(WheelHint);
	ch_MHWheel.Checked(class'MHOverlay'.default.bWheel);
	ch_MHWheel.OnChange = MHChange;

	bCrosshairInit = true;
	co_CrossShape = moComboBox(AddComponent("XInterface.moComboBox"));
	Place(co_CrossShape, 0.53, 0.10, 0.28, 0.06);
	co_CrossShape.SetCaption(CrossShapeText);
	co_CrossShape.SetHint(CrossShapeHint);
	co_CrossShape.ReadOnly(true);
	for ( i = 0; i < 3; i++ )
		co_CrossShape.AddItem(CrossShapes[i]);
	co_CrossShape.SilentSetIndex(Clamp(class'MHCrosshair'.default.Shape, 0, 2));
	co_CrossShape.OnChange = CrossChange;
	for ( i = 0; i < 6; i++ )
	{
		CrossSw[i] = MHAccentSwatch(AddComponent("ModernHUD.MHAccentSwatch"));
		Place(CrossSw[i], 0.53 + i * 0.042, 0.19, 0.032, 0.045);
		CrossSw[i].SwColor = CrossColors[i];
		CrossSw[i].Index = i;
		CrossSw[i].SetHint(CrossHints[i]);
		CrossSw[i].OnClick = CrossColorClick;
	}
	sl_CrossSize = moSlider(AddComponent("XInterface.moSlider"));
	Place(sl_CrossSize, 0.53, 0.28, 0.28, 0.06);
	sl_CrossSize.SetCaption(CrossSizeText);
	sl_CrossSize.SetHint(CrossSizeHint);
	sl_CrossSize.Setup(1, 12, true);
	sl_CrossSize.SetComponentValue(string(Clamp(class'MHCrosshair'.default.Size, 1, 12)), true);
	sl_CrossSize.OnChange = CrossChange;
	CrossPreview = MHCrosshairPreview(AddComponent("ModernHUD.MHCrosshairPreview"));
	Place(CrossPreview, 0.84, 0.15, 0.12, 0.18);
	bCrosshairInit = false;
	RefreshCrosshair();
	Refresh();
}

function RefreshCrosshair()
{
	local int i;

	for ( i = 0; i < 6; i++ )
		if ( CrossSw[i] != None )
			CrossSw[i].bPicked = (i == Clamp(class'MHCrosshair'.default.ColorIndex, 0, 5));
}

function CrossChange(GUIComponent Sender)
{
	if ( bCrosshairInit )
		return;
	if ( Sender == co_CrossShape )
		class'MHCrosshair'.default.Shape = byte(Clamp(co_CrossShape.GetIndex(), 0, 2));
	else if ( Sender == sl_CrossSize )
		class'MHCrosshair'.default.Size = Clamp(int(sl_CrossSize.GetValue() + 0.5), 1, 12);
	else
		return;
	class'MHCrosshair'.static.StaticSaveConfig();
}

function bool CrossColorClick(GUIComponent Sender)
{
	local MHAccentSwatch Swatch;

	Swatch = MHAccentSwatch(Sender);
	if ( bCrosshairInit || Swatch == None || Swatch.Index < 0 || Swatch.Index > 5 )
		return false;
	class'MHCrosshair'.default.ColorIndex = byte(Swatch.Index);
	class'MHCrosshair'.static.StaticSaveConfig();
	RefreshCrosshair();
	return true;
}

function Place(GUIComponent C, float L, float T, float W, float H)
{
	C.WinLeft = L;
	C.WinTop = T;
	C.WinWidth = W;
	C.WinHeight = H;
	C.bBoundToParent = true;
	C.bScaleToParent = true;
}

// Номер выбранного акцента (по ModernHUD.ini), неизвестное имя — красный.
function int Current()
{
	local int i;

	for ( i = 0; i < 5; i++ )
		if ( AccentNames[i] ~= class'MHMenu'.default.Accent )
			return i;
	return 0;
}

function Refresh()
{
	local int i, c;

	c = Current();
	for ( i = 0; i < 5; i++ )
		Sw[i].bPicked = (i == c);
	l_Title.TextColor = AccentColors[c];
}

function bool SwatchClick(GUIComponent Sender)
{
	local MHAccentSwatch S;

	S = MHAccentSwatch(Sender);
	if ( S == None )
		return false;
	class'MHMenu'.default.Accent = AccentNames[S.Index];
	class'MHMenu'.static.StaticSaveConfig();
	class'MHAccent'.static.ApplyAll(Controller);   // окна меню — сразу (MHAccent), худ и главное меню — тоже
	Refresh();
	return true;
}

function MHChange(GUIComponent Sender)
{
	if ( Sender == ch_MHEnabled )
		class'MHOverlay'.default.bEnabled = ch_MHEnabled.IsChecked();
	else if ( Sender == ch_MHWheel )
		class'MHOverlay'.default.bWheel = ch_MHWheel.IsChecked();
	else
		return;
	// живой худ один на всю игру (переживает смену карт) — меняем и его, иначе действовало бы только после перезапуска
	if ( class'MHOverlay'.default.KeepOverlay != None )
	{
		class'MHOverlay'.default.KeepOverlay.bWheel = class'MHOverlay'.default.bWheel;
		class'MHOverlay'.default.KeepOverlay.bEnabled = class'MHOverlay'.default.bEnabled;
	}
	class'MHOverlay'.static.StaticSaveConfig();
}

defaultproperties
{
	BlockLeft=0.5553
	BlockTop=0.43

	AccentNames(0)="red"
	AccentNames(1)="yellow"
	AccentNames(2)="blue"
	AccentNames(3)="pink"
	AccentNames(4)="white"
	AccentColors(0)=(R=255,G=26,B=56,A=255)
	AccentColors(1)=(R=255,G=214,B=10,A=255)
	AccentColors(2)=(R=41,G=148,B=255,A=255)
	AccentColors(3)=(R=255,G=71,B=178,A=255)
	AccentColors(4)=(R=219,G=219,B=219,A=255)
	AccentHints(0)="Красный"
	AccentHints(1)="Желтый"
	AccentHints(2)="Синий"
	AccentHints(3)="Розовый"
	AccentHints(4)="Белый"

	TitleText="Оформление ModernHUD: цвет акцента"
	NoteText="Цвет меняется сразу: меню, окна и худ"
	EnabledText="Новый худ"
	EnabledHint="ModernHUD вместо худа сервера (то же, что команда mhud в консоли)."
	WheelText="Колесо оружия"
	WheelHint="Колесо выбора оружия вместо полосы сверху. Действует сразу."
	CrossShapeText="Прицел"
	CrossColorText="Цвет прицела"
	CrossSizeText="Размер"
	CrossPreviewText="Предпросмотр"
	CrossShapeHint="Выключен, точка или перекрестие. Применяется сразу."
	CrossSizeHint="Размер прицела: от 1 до 12."
	CrossShapes(0)="Выключен"
	CrossShapes(1)="Точка"
	CrossShapes(2)="Перекрестие"
	CrossHints(0)="Зелёный"
	CrossHints(1)="Голубой"
	CrossHints(2)="Жёлтый"
	CrossHints(3)="Розовый"
	CrossHints(4)="Белый"
	CrossHints(5)="Красный"
	CrossColors(0)=(R=80,G=255,B=100,A=255)
	CrossColors(1)=(R=70,G=220,B=255,A=255)
	CrossColors(2)=(R=255,G=220,B=45,A=255)
	CrossColors(3)=(R=255,G=100,B=210,A=255)
	CrossColors(4)=(R=255,G=255,B=255,A=255)
	CrossColors(5)=(R=255,G=65,B=65,A=255)
}
