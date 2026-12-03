// Новый вид главного меню KF (картинка автора ProjectKF\Ideas\Menu\Визуал главного меню.png и демка
// HUD\mockup\menu_demo.html#main): логотип сверху слева, под ним кнопки-боксы с иконками (арт автора
// Art_Source: buttons.png, icons.png; нарезка tools/menu_icons.py; боксы белые, красятся акцентом на ходу),
// затемнение слева, плашка «Последний сервер» справа внизу, подпись версии.
// Меню остаётся ванильным (KFGUI.KFMainMenu, кнопки и их действия те же) — меняется только раскладка и
// отрисовка. Сам объект — кнопка «Подключиться» на плашке; он же держит функции отрисовки.
// Подключает MHKeeper: при каждой новой странице главного меню вызывает Apply (см. Arm — ранний запуск сторожа
// из стиля MHStyFooter, ещё до первого главного меню).
// Строки с кириллицей — только в defaultproperties (ucc KF падает на кириллице в коде функций).
class MHMainLook extends GUIButton;

#exec TEXTURE IMPORT NAME=MHGradH FILE=Textures\MHGradH.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMBtn0 FILE=Textures\MMBtn0.tga MIPS=OFF ALPHA=1 DXT=5 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMBtn1 FILE=Textures\MMBtn1.tga MIPS=OFF ALPHA=1 DXT=5 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMBtn2 FILE=Textures\MMBtn2.tga MIPS=OFF ALPHA=1 DXT=5 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMIcoPlay FILE=Textures\MMIcoPlay.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMIcoNet FILE=Textures\MMIcoNet.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMIcoProfile FILE=Textures\MMIcoProfile.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMIcoSettings FILE=Textures\MMIcoSettings.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMIcoQuit FILE=Textures\MMIcoQuit.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMIcoHex FILE=Textures\MMIcoHex.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMIcoHost FILE=Textures\MMIcoHost.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMIcoWorkshop FILE=Textures\MMIcoWorkshop.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMLogoBase FILE=Textures\MMLogoBase.tga MIPS=OFF ALPHA=1 DXT=5 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MMLogoTint FILE=Textures\MMLogoTint.tga MIPS=OFF ALPHA=1 DXT=5 LODSET=LODSET_Interface

var KFMainMenu Page;
var GUIButton Btn[8];
var Material Ico[8];
var float BtnGap[8];          // доп. отступ перед кнопкой (разделитель), доля экрана
var int NBtn;

var float MenuLeft, MenuTop, BtnW, BtnH, BtnStep, LogoW;
var float PanelW, PanelH, PanelRight, PanelBottom;
var Font FBtn, FSmall, FName;
var int FontForX;

var string LastCap, ConnectText, FootSuffix, Sep;
var Color Accent;
// где рамка в текстурах MMBtn* (512x256, см. menu_icons.py) и куски для растяжки по ширине
var float TexL, TexR, TexT, TexB, CapL, CapR;

// ---------- подключение ----------

// Ранний запуск сторожа: вызывается из MHStyFooter.Initialize(), когда GUIController создаёт стили.
// Сторож попадает в глобальные дополнения сразу за пустышкой (см. MHKeeper, MHDummy).
static function Arm(GUIController GC)
{
	local InteractionMaster IM;
	local MHKeeper K;
	local int i;

	if ( GC == None || GC.Master == None )
		return;
	IM = GC.Master;
	for ( i = 0; i < IM.GlobalInteractions.Length; i++ )
		if ( MHKeeper(IM.GlobalInteractions[i]) != None )
			return;
	K = new class'MHKeeper';
	K.Master = IM;
	K.ViewportOwner = GC.ViewportOwner;
	K.GC = GC;
	K.Initialize();
	class'MHOverlay'.default.KeepKeeper = K;
	K.ArrangeGlobal(IM);
	Log("ModernHUD: keeper armed from style");
}

static function Apply(KFMainMenu M)
{
	local int i;
	local MHMainLook L;

	if ( M == None )
		return;
	for ( i = 0; i < M.Controls.Length; i++ )
		if ( MHMainLook(M.Controls[i]) != None )
			return;
	L = MHMainLook(M.AddComponent("ModernHUD.MHMainLook"));
	if ( L != None )
	{
		L.Setup(M);
		Log("ModernHUD: main menu restyled");
	}
}

function AddBtn(GUIButton B, Material I, optional float Gap)
{
	if ( B == None )
		return;
	Btn[NBtn] = B;
	Ico[NBtn] = I;
	BtnGap[NBtn] = Gap;
	NBtn++;
}

function Setup(KFMainMenu M)
{
	local int i;
	local float Y, Aspect;

	Page = M;

	// порядок как в демке: Одиночная, Сетевая, Создать | Профиль, Параметры, DLC, Мастерская | Выход
	AddBtn(M.b_InstantAction, Texture'MMIcoPlay');
	AddBtn(M.b_MultiPlayer, Texture'MMIcoNet');
	AddBtn(M.b_Host, Texture'MMIcoHost');
	AddBtn(M.b_Profile, Texture'MMIcoProfile', 0.02);
	AddBtn(M.b_Settings, Texture'MMIcoSettings');
	AddBtn(M.b_DLC, Texture'MMIcoHex');
	AddBtn(M.b_Workshop, Texture'MMIcoWorkshop');
	AddBtn(M.b_Quit, Texture'MMIcoQuit', 0.02);

	Y = MenuTop;
	for ( i = 0; i < NBtn; i++ )
	{
		Y += BtnGap[i];
		Btn[i].WinLeft = MenuLeft;
		Btn[i].WinTop = Y;
		Btn[i].WinWidth = BtnW;
		Btn[i].WinHeight = BtnH;
		Btn[i].OnDraw = SkipDraw;
		Y += BtnH + BtnStep;
	}

	// логотип 2:1 (KFStart 1024x512); ISTY_Scaled тянет картинку в рамку — держим пропорции экрана
	Aspect = 16.0 / 9.0;
	if ( Controller != None && Controller.ResY > 0 )
		Aspect = float(Controller.ResX) / float(Controller.ResY);
	M.KFLogoBit.WinLeft = MenuLeft - 0.006;
	M.KFLogoBit.WinTop = 0.03;
	M.KFLogoBit.WinWidth = LogoW;
	M.KFLogoBit.WinHeight = LogoW * Aspect / 2.0;

	M.KFBackground.Image = Texture'MHMenuBg';
	M.KFBackground.OnRendered = BgRendered;
	M.OnDraw = PageDraw;

	// сам объект — кнопка «Подключиться» на плашке последнего сервера
	WinLeft = 1.0 - PanelRight - PanelW + 0.012;
	WinTop = 1.0 - PanelBottom - 0.058;
	WinWidth = 0.13;
	WinHeight = 0.042;
	OnDraw = SkipDraw;
	OnClick = ConnectClick;
	Hint = class'MHMenu'.default.LastServerAddr;
	SetVisibility(class'MHMenu'.default.LastServerAddr != "");
	HideVanilla();
}

static function int CurAccent()
{
	local int i;

	for ( i = 0; i < 5; i++ )
		if ( class'MHHudTab1'.default.AccentNames[i] ~= class'MHMenu'.default.Accent )
			return i;
	return 0;
}

// Цвет акцента меню (ModernHUD.ini [ModernHUD.MHMenu] Accent) — читать каждый кадр, тогда смена видна сразу.
static function Color AccentColor()
{
	return class'MHHudTab1'.default.AccentColors[CurAccent()];
}

// Плитки DLC, номер версии (рисуем сами в подписи) — Opened() у KFMainMenu снова их показывает,
// поэтому проверяем каждый кадр.
function HideVanilla()
{
	HideIt(Page.KFWeaponDLCImage);
	HideIt(Page.KFWeaponDLCOverlay);
	HideIt(Page.KFCharacterDLCImage);
	HideIt(Page.KFCharacterDLCOverlay);
	HideIt(Page.KFVersionNum);
	HideIt(Page.KFLogoBit);              // логотип рисуем сами: буквы + «кровь» цветом акцента
	HideIt(Page.KFBackgroundOverlay);    // плёночное зерно FilmgrainOverlayFB — сильно дёргалось (тест 02.11)
}

function HideIt(GUIComponent C)
{
	if ( C != None && C.bVisible )
		C.SetVisibility(false);
}

function bool SkipDraw(Canvas C)
{
	return true;
}

// Вместо KFMainMenu.MyOnDraw (красная подсветка кнопок): только подпись загрузки Мастерской.
function bool PageDraw(Canvas C)
{
	local PlayerController PC;
	local bool bHas;

	HideVanilla();
	// плашка «Последний сервер»: сервер запоминается в игре, а страница меню живёт всю сессию — проверяем каждый кадр
	bHas = class'MHMenu'.default.LastServerAddr != "";
	if ( bVisible != bHas )
		SetVisibility(bHas);
	Hint = class'MHMenu'.default.LastServerAddr;
	PC = Page.PlayerOwner();
	if ( PC != None && PC.SubscribedFileDownloadTitle != "" && Page.KFWorkshopDownload != None )
	{
		if ( PC.SubscribedFileDownloadIndex != -1 )
			Page.KFWorkshopDownload.Caption = Page.DownloadingText @ "|" @ PC.SubscribedFileDownloadTitle @ "|"
				@ int(PC.DownloadFileProgress * 100) $ "%";
		else
			Page.KFWorkshopDownload.Caption = PC.SubscribedFileDownloadTitle @ "|" @ Page.DownloadedText;
	}
	return false;
}

// ---------- отрисовка (сразу после фона, под логотипом и плёночным зерном) ----------

function PickFonts(Canvas C)
{
	local float XL, YL, H;

	if ( FontForX == int(C.ClipX) && FBtn != None )
		return;
	FontForX = int(C.ClipX);
	H = BtnH * C.ClipY;
	FBtn = Controller.GetMenuFont("UT2LargeFont").GetFont(C.ClipX);
	C.Font = FBtn;
	C.StrLen("W", XL, YL);
	if ( YL > H * 0.62 )
		FBtn = Controller.GetMenuFont("UT2MenuFont").GetFont(C.ClipX);
	FName = Controller.GetMenuFont("UT2MenuFont").GetFont(C.ClipX);
	FSmall = Controller.GetMenuFont("UT2SmallFont").GetFont(C.ClipX);
}

function Rect(Canvas C, float X, float Y, float W, float H, Color Col, optional Material M)
{
	if ( M == None )
		M = Texture'MHWhite';
	C.DrawColor = Col;
	C.SetPos(X, Y);
	C.DrawTile(M, W, H, 0, 0, M.MaterialUSize(), M.MaterialVSize());
}

function bool Hot(GUIComponent B)
{
	return B.MenuState == MSAT_Watched || B.MenuState == MSAT_Focused || B.MenuState == MSAT_Pressed;
}

function Color Mix(Color A, Color B, float T)
{
	local Color R;

	R.R = byte(float(A.R) + (float(B.R) - float(A.R)) * T);
	R.G = byte(float(A.G) + (float(B.G) - float(A.G)) * T);
	R.B = byte(float(A.B) + (float(B.B) - float(A.B)) * T);
	R.A = 255;
	return R;
}

function BgRendered(Canvas C)
{
	local int i;

	if ( Page == None )
		return;
	C.Reset();
	C.Style = 1; // STY_Normal
	Rect(C, 0, 0, C.ClipX, C.ClipY, class'Canvas'.static.MakeColor(255, 255, 255, 255), Texture'MHMenuBg');
	C.Style = 5; // STY_Alpha
	PickFonts(C);
	// акцент читаем каждый кадр: выбор во вкладке «Интерфейс» виден сразу
	Accent = AccentColor();

	// затемнение слева: 0.86 у края, к ~60% ширины сходит на нет
	Rect(C, 0, 0, C.ClipX * 0.62, C.ClipY, class'Canvas'.static.MakeColor(0, 0, 0, 225), Texture'MHGradH');

	DrawLogo(C);
	for ( i = 0; i < NBtn; i++ )
		if ( Btn[i].bVisible )
			DrawBtn(C, Btn[i], Ico[i], i == NBtn - 1);

	DrawFooter(C);
	if ( bVisible )
		DrawLastServer(C);
}

// Бокс кнопки: рамка текстуры совпадает с прямоугольником кнопки, свечение выходит за него.
// Три куска: левый и правый (скос) в пропорции, середина тянется по ширине.
function DrawBox(Canvas C, Material M, float X, float Y, float W, float H, Color Col)
{
	local float S, X0, Y0, LW, RW;

	S = H / (TexB - TexT);
	X0 = X - TexL * S;
	Y0 = Y - TexT * S;
	LW = CapL * S;
	RW = (512 - CapR) * S;
	C.DrawColor = Col;
	C.SetPos(X0, Y0);
	C.DrawTile(M, LW, 256 * S, 0, 0, CapL, 256);
	C.SetPos(X0 + LW, Y0);
	C.DrawTile(M, FMax(0, X + W + (512 - TexR) * S - RW - X0 - LW), 256 * S, CapL, 0, CapR - CapL, 256);
	C.SetPos(X + W + (512 - TexR) * S - RW, Y0);
	C.DrawTile(M, RW, 256 * S, CapR, 0, 512 - CapR, 256);
}

function DrawBtn(Canvas C, GUIButton B, Material I, bool bQuit)
{
	local float X, Y, W, H, S, XL, YL, Avail;
	local bool bHot;
	local string Cap;
	local Material Box;

	X = B.ActualLeft();
	Y = B.ActualTop();
	W = B.ActualWidth();
	H = B.ActualHeight();
	bHot = Hot(B);
	// подложка внутри рамки — тёмная, чтобы текст читался на любом кадре фона
	Rect(C, X + 2, Y + 2, W - 4, H - 4, class'Canvas'.static.MakeColor(0, 0, 0, 150));
	if ( B.MenuState == MSAT_Pressed )
		Box = Texture'MMBtn2';
	else if ( bHot )
		Box = Texture'MMBtn1';
	else
		Box = Texture'MMBtn0';
	if ( bHot )
		DrawBox(C, Box, X, Y, W, H, Accent);
	else
		DrawBox(C, Box, X, Y, W, H, class'Canvas'.static.MakeColor(Accent.R, Accent.G, Accent.B, 120));

	S = int(H * 0.5 + 0.5);
	if ( bHot )
		C.DrawColor = Accent;
	else
		C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(235, 236, 238, 255));
	C.SetPos(X + H * 0.3, Y + (H - S) / 2);
	C.DrawTile(I, S, S, 0, 0, I.MaterialUSize(), I.MaterialVSize());

	// подпись не шире места справа от иконки: сначала шрифт меньше, потом многоточие
	Cap = Upper(B.Caption);
	Avail = W - H * 0.3 - S - H * 0.3 - H * 0.35;
	C.Font = FBtn;
	C.StrLen(Cap, XL, YL);
	if ( XL > Avail )
	{
		C.Font = FName;
		C.StrLen(Cap, XL, YL);
	}
	if ( XL > Avail )
	{
		C.Font = FSmall;
		C.StrLen(Cap, XL, YL);
	}
	Cap = Fit(C, Cap, Avail);
	if ( bHot )
		C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(255, 255, 255, 255));
	else
		C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(225, 226, 230, 255));
	C.SetPos(X + H * 0.3 + S + H * 0.3, Y + (H - YL) / 2);
	C.DrawTextClipped(Cap);
}

// Логотип KILLING FLOOR (KFStart автора): серые буквы и маска крови, крашеная акцентом (menu_icons.logo).
// По центру сверху, крупно (просьба автора 02.11); столбик кнопок — слева под ним.
function DrawLogo(Canvas C)
{
	local float X, Y, W;

	W = C.ClipX * LogoW;
	X = (C.ClipX - W) / 2;
	Y = C.ClipY * 0.01;
	C.DrawColor = class'Canvas'.static.MakeColor(255, 255, 255, 255);
	C.SetPos(X, Y);
	C.DrawTile(Texture'MMLogoBase', W, W / 2, 0, 0, 1024, 512);
	C.DrawColor = Accent;
	C.SetPos(X, Y);
	C.DrawTile(Texture'MMLogoTint', W, W / 2, 0, 0, 1024, 512);
}

function DrawFooter(Canvas C)
{
	local string S;

	S = "KILLING FLOOR";
	if ( Page.KFVersionNum != None && Page.KFVersionNum.Caption != "" )
		S = S $ Sep $ Page.KFVersionNum.Caption;
	S = S $ FootSuffix;
	C.Font = FSmall;
	C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(110, 112, 118, 255));
	C.SetPos(C.ClipX * (MenuLeft + 0.012), C.ClipY * 0.955);
	C.DrawTextClipped(S);
}

// Без цветовых кодов KF (Chr(27) и три байта цвета) — ими раскрашены имена серверов Sunrise.
// Светлый/серый текст меню с оттенком акцента (автор: текст должен меняться вместе с акцентом). Альфа сохраняется.
static function Color Tint(Color C)
{
	local Color A, R;
	local float K;

	A = AccentColor();
	K = 0.16;
	R.R = byte(float(C.R) + (float(A.R) - float(C.R)) * K);
	R.G = byte(float(C.G) + (float(A.G) - float(C.G)) * K);
	R.B = byte(float(C.B) + (float(A.B) - float(C.B)) * K);
	R.A = C.A;
	return R;
}

static function string NoColor(string S)
{
	local string R;
	local int i;

	for ( i = 0; i < Len(S); i++ )
	{
		if ( Asc(Mid(S, i, 1)) == 27 )
			i += 3;
		else
			R = R $ Mid(S, i, 1);
	}
	return R;
}

// Заглавные с кириллицей (Caps() в KF меняет только латиницу): а..я -> А..Я, ё -> Ё.
static function string Upper(string S)
{
	local string R;
	local int i, c;

	S = Caps(S);
	for ( i = 0; i < Len(S); i++ )
	{
		c = Asc(Mid(S, i, 1));
		if ( c >= 1072 && c <= 1103 )
			c -= 32;
		else if ( c == 1105 )
			c = 1025;
		R = R $ Chr(c);
	}
	return R;
}

// Перенос по словам: в S остаётся первая строка (не шире W), возвращается остаток.
static function string Wrap(Canvas C, out string S, float W)
{
	local float XL, YL;
	local int i, Cut;
	local string Rest;

	C.StrLen(S, XL, YL);
	if ( XL <= W )
		return "";
	// пробел — обычный или неразрывный (160: в именах серверов Sunrise бывает такой)
	Cut = -1;
	for ( i = 1; i < Len(S); i++ )
	{
		if ( Asc(Mid(S, i, 1)) != 32 && Asc(Mid(S, i, 1)) != 160 )
			continue;
		C.StrLen(Left(S, i), XL, YL);
		if ( XL > W )
			break;
		Cut = i;
	}
	if ( Cut > 0 )
	{
		Rest = Mid(S, Cut + 1);
		S = Left(S, Cut);
		return Rest;
	}
	// пробела нет — режем по буквам
	for ( i = Len(S) - 1; i > 1; i-- )
	{
		C.StrLen(Left(S, i), XL, YL);
		if ( XL <= W )
			break;
	}
	Rest = Mid(S, i);
	S = Left(S, i);
	return Rest;
}

// Строка не шире W: лишнее заменяется многоточием.
function string Fit(Canvas C, string S, float W)
{
	local float XL, YL;

	C.StrLen(S, XL, YL);
	if ( XL <= W )
		return S;
	while ( Len(S) > 1 )
	{
		S = Left(S, Len(S) - 1);
		C.StrLen(S $ "...", XL, YL);
		if ( XL <= W )
			break;
	}
	return S $ "...";
}

function DrawLastServer(Canvas C)
{
	local float X, Y, W, H, P, XL, YL, BX, BY, BW, BH, S, NameH;
	local string Map, Name1, Name2;

	W = C.ClipX * PanelW;
	H = C.ClipY * PanelH;
	X = C.ClipX * (1.0 - PanelRight) - W;
	Y = C.ClipY * (1.0 - PanelBottom) - H;
	P = C.ClipY * 0.02;

	Rect(C, X, Y, W, H, class'Canvas'.static.MakeColor(14, 14, 16, 225));
	Rect(C, X, Y, W, 1, class'Canvas'.static.MakeColor(255, 255, 255, 22));
	Rect(C, X, Y + H - 1, W, 1, class'Canvas'.static.MakeColor(255, 255, 255, 22));
	Rect(C, X + W - 1, Y, 1, H, class'Canvas'.static.MakeColor(255, 255, 255, 22));
	Rect(C, X, Y, FMax(2, int(C.ClipY / 256)), H, Accent);

	C.Font = FSmall;
	C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(130, 132, 138, 255));
	C.SetPos(X + P, Y + P * 0.8);
	C.DrawTextClipped(Upper(LastCap));
	C.StrLen("W", XL, YL);

	// имя сервера Sunrise длинное — в две строки по словам, остаток — многоточием
	C.Font = FName;
	C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(235, 236, 238, 255));
	Name1 = NoColor(class'MHMenu'.default.LastServerName);
	Name2 = Wrap(C, Name1, W - P * 2);
	C.SetPos(X + P, Y + P * 0.8 + YL * 1.35);
	C.DrawTextClipped(Name1);
	C.StrLen("W", XL, NameH);
	if ( Name2 != "" )
	{
		C.SetPos(X + P, Y + P * 0.8 + YL * 1.35 + NameH);
		C.DrawTextClipped(Fit(C, Name2, W - P * 2));
	}

	Map = class'MHMenu'.default.LastServerMap;
	if ( Map != "" )
		Map = Map $ Sep;
	Map = Map $ class'MHMenu'.default.LastServerAddr;
	C.Font = FSmall;
	C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(150, 152, 158, 255));
	C.SetPos(X + P, Y + P * 0.8 + YL * 1.6 + NameH * 2);
	C.DrawTextClipped(Fit(C, Map, W - P * 2));

	// кнопка «Подключиться» (этот объект): заливка акцентом, при наведении светлее
	BX = ActualLeft();
	BY = ActualTop();
	BW = ActualWidth();
	BH = ActualHeight();
	Rect(C, BX + 2, BY + 2, BW - 4, BH - 4, class'Canvas'.static.MakeColor(0, 0, 0, 150));
	if ( Hot(self) )
		DrawBox(C, Texture'MMBtn1', BX, BY, BW, BH, Accent);
	else
		DrawBox(C, Texture'MMBtn0', BX, BY, BW, BH, Accent);
	S = int(BH * 0.4 + 0.5);
	C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(255, 255, 255, 255));
	C.SetPos(BX + BH * 0.35, BY + (BH - S) / 2);
	C.DrawTile(Texture'MMIcoPlay', S, S, 0, 0, 128, 128);
	C.Font = FSmall;
	C.StrLen(ConnectText, XL, YL);
	C.SetPos(BX + BH * 0.35 + S + BH * 0.25, BY + (BH - YL) / 2);
	C.DrawTextClipped(ConnectText);
}

function bool ConnectClick(GUIComponent Sender)
{
	local PlayerController PC;
	local string A;

	A = class'MHMenu'.default.LastServerAddr;
	PC = Page.PlayerOwner();
	if ( A == "" || PC == None )
		return true;
	Log("ModernHUD: connect to last server " $ A);
	Controller.CloseAll(false, true);
	PC.ClientTravel(A, TRAVEL_Absolute, false);
	return true;
}

defaultproperties
{
	MenuLeft=0.05
	MenuTop=0.30
	BtnW=0.25
	BtnH=0.056
	BtnStep=0.009
	TexL=47
	TexR=465
	TexT=65
	TexB=191
	CapL=110
	CapR=400
	LogoW=0.40
	PanelW=0.28
	PanelH=0.22
	PanelRight=0.03
	PanelBottom=0.045

	LastCap="Последний сервер"
	ConnectText="ПОДКЛЮЧИТЬСЯ"
	FootSuffix="  |  ModernHUD by KOTuk"
	Sep="  |  "

	StyleName="NoBackground"
	bNeverFocus=true
	bTabStop=false
	RenderWeight=0.6
}
