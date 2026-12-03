// Плавающие окна KF/Sunrise (FloatingWindow): Escape-меню Sunrise (SRInvasionLoginMenu), голосование за карты
// (KFMapVoteV2), профиль, выбор персонажа, сообщения. Окно и его пункты остаются серверными/ванильными — меняется
// только отрисовка, тем же оформлением, что «Параметры» (MHSettingsLook): тёмная панель с линией акцента сверху,
// заголовок заглавными, вкладки (без иконок) с полосой акцента у активной, секции, переключатели, заголовки колонок,
// кнопки (тёмные с рамкой, под мышью — рамка акцента), крестик закрытия.
// Escape-меню (UT2K4PlayerLoginMenu и наследники): вкладки справа столбиком с иконками, как в демке (#esc).
// GUITabControl раскладывает кнопки вкладок в C++ только в ряд — поэтому ряд схлопываем (TabHeight почти 0,
// панели прижимаются под заголовок), а справа ставим свои кнопки (VTabs), клик = ActivateTab. «Профиль» — тоже
// вкладкой: клик нажимает кнопку «Профиль» внизу панели (Sunrise открывает SRProfilePage), саму кнопку прячем.
// Окно голосования (KFMapVoteV2): английские подписи переводим на ходу (таблица TrFrom/TrTo).
// Подключает MHKeeper: Apply при открытии окна и раз в секунду (новые элементы, вкладки).
class MHWinLook extends MHSettingsLook;

var GUIPage WPage;
var GUITabControl WTabs;        // первая панель вкладок окна (у Escape-меню — c_Main)
var GUIHeader WHead;
var array<GUIButton> VTabs;     // свои кнопки вкладок справа (Tag = номер вкладки, -1 — «Профиль»)
var float ColW;                 // ширина столбика вкладок (доля исходной ширины окна)
var bool bWidened;              // окно Escape уже расширено под столбик
var float TabOff, TabW, TabH;   // c_Main до расширения: отступ от левого края окна, ширина, высота (пиксели)
var string ProfileText;         // подпись кнопки «Профиль» Sunrise
var array<string> TrFrom, TrTo; // перевод подписей (голосование)
var UT2K4Tab_MidGameVoiceChat VoiceTab;   // «Связь» Escape (своя раскладка, DrawVoice)
var array<GUIButton> VBtn;                // её прозрачные кнопки: карточка + 3 переключателя на игрока
var float VoiceX, VoiceY, VoiceW, VoiceH, VoiceRX, VoiceRW, VoiceRH, VoiceCap;
var int VoiceN;
var localized string VoiceHead, NoPlayersText, SpecsText, NoSpecsText, SiteText, DonateText;
var string RaceProp[3], RaceRu[3];   // фильтр выбора персонажа: свойства SRModelSelect и перевод
var GUIButton EscClose;          // свой крестик шапки Escape
var Actor SpinLast;               // модель профиля (FixSpinny)
var rotator SpinSet;
var int SpinYaw;
var array<string> BtnCap;       // подписи кнопок Escape -> иконки BtnIco (по порядку)
var array<Material> BtnIco;
var array<GUIComponent> Moved;    // элементы, уже опущенные под подпись секции (смайлы)
var string HoursText, MinText;
var array<string> StatName;
var array<string> StatVal;
var array<int> StatFmt;
var float StatTime;               // когда последний раз читали значения
var GUIComponent StatList;
var class<MHHealthReader> StatReader;
var int DiagN;
// Escape как в демке: окно, шапка, подвал (пиксели, считаются каждый кадр в VLayout)
var float EscX, EscY, EscW, EscH, EscHH, EscFH, EscCW, EscHeadR, EscFootL;
var array<GUIButton> HeadB;       // кнопки Sunrise в шапке (престиж, форум, донат, Discord, язык)
var array<GUIButton> FootB;       // кнопки подвала активной панели (по подписи, FootKey)
var array<int> FootS, FootK;      // сторона (0 — слева, 1 — справа) и номер в FootKey
var array<string> FootKey;        // начала подписей кнопок подвала, заглавными (рус. и англ.)
var array<int> FootSide, FootTone;
var array<GUIButton> FPx, FPxO;   // двойники кнопок подвала и их оригиналы
var array<MHSkin> FPxS;
var array<int> FPxSide;
var moCheckBox OptCo[32];          // «Настройки сервера»: флажки и прямоугольники строк
var GUIButton OptBtn[32];          // прозрачная область на всю строку настройки
var float OptX[32], OptY[32], OptW[32], OptH[32];
var int OptN;
var GUIVertScrollBar VoiceScroll, SpecScroll;
var array<GUIButton> SpecBtn;
var array<string> VoiceRowIDs, SpecRowIDs;
var int VoiceTop, SpecTop, SpecN;
var float SpecX, SpecY, SpecW, SpecH, SpecRH;
var bool bVoiceKeyHooked;
var UT2K4Tab_MidGameVoiceChat VoiceSource;
var array<string> StatDef;        // свои подписи статистики (без сервера у Sunrise пусто)
var array<int> StatDmg;           // строки статистики с уроном (плитка «Урон» — их сумма)
var string DmgText, MlnText, IfOnText;
var array<string> PerkKey, PerkBase, TierName, PriKey;
var GUIImage ProfBg;              // профиль Sunrise: подложка-окно (первый элемент страницы)
var string PrestKey;              // «ПРЕСТИЖ» — кнопка «Получить престиж» (золотая)

delegate bool OriginalVoicePageKey(out byte Key, out byte State, float Delta);
delegate bool OriginalVoicePreDraw(Canvas C);

static function ApplyWin(GUIPage P)
{
	local int i;
	local MHWinLook L;

	if ( P == None )
		return;
	for ( i = 0; i < P.Controls.Length; i++ )
		if ( MHWinLook(P.Controls[i]) != None )
		{
			MHWinLook(P.Controls[i]).WScan();
			return;
		}
	L = MHWinLook(P.AddComponent("ModernHUD.MHWinLook"));
	if ( L != None )
	{
		L.WSetup(P);
		Log("ModernHUD: window restyled " $ P.Class.Name $ ", skins " $ L.Skins.Length);
	}
}

function WSetup(GUIPage P)
{
	local FloatingWindow FW;
	local int i;

	WPage = P;
	FW = FloatingWindow(P);
	if ( FW != None )
	{
		if ( FW.i_FrameBG != None )
			FW.i_FrameBG.OnDraw = WFrame;
		if ( FW.t_WindowTitle != None )
		{
			WHead = FW.t_WindowTitle;
			WHead.OnDraw = WHeader;
		}
		if ( FW.b_ExitButton != None )
		{
			CloseBtn = FW.b_ExitButton;
			CloseBtn.OnDraw = CloseDraw;
		}
	}
	// профиль (KFProfilePage, у Sunrise SRProfilePage): своей рамки нет — окно рисуем сами до панели
	if ( KFProfilePage(P) != None )
	{
		// своя картинка первым элементом страницы: рисует окно и ставит панель с подвалом (OnPreDraw страницы не зовётся)
		ProfBg = GUIImage(P.AddComponent("XInterface.GUIImage"));
		if ( ProfBg != None )
		{
			P.Controls.Remove(P.Controls.Length - 1, 1);
			P.Controls.Insert(0, 1);
			P.Controls[0] = ProfBg;
			ProfBg.WinLeft = 0;
			ProfBg.WinTop = 0;
			ProfBg.WinWidth = 1;
			ProfBg.WinHeight = 1;
			ProfBg.RenderWeight = 0.0001;
			ProfBg.bAcceptsInput = false;
			ProfBg.bNeverFocus = true;
			ProfBg.OnDraw = ProfDraw;
		}
	}
	// Escape Sunrise: кнопки у верхнего края окна (WinTop 0.003) — в шапку справа
	if ( UT2K4PlayerLoginMenu(P) != None )
		for ( i = 0; i < P.Controls.Length; i++ )
			if ( GUIButton(P.Controls[i]) != None && P.Controls[i] != CloseBtn && P.Controls[i].WinTop < 0.06
				&& GUIButton(P.Controls[i]).Caption != "" )
			{
				if ( InStr(class'MHMainLook'.static.Upper(GUIButton(P.Controls[i]).Caption), PrestKey) >= 0 )
				{
					HeadB.Insert(0, 1);
					HeadB[0] = GUIButton(P.Controls[i]);
					AddButton(GUIButton(P.Controls[i]), Texture'BRIcoStar', false, 1);
				}
				else
				{
					// как в демке: язык — переключатель «RU | EN», остальные (Discord, донат, сайт) — без рамки
					HeadB[HeadB.Length] = GUIButton(P.Controls[i]);
					if ( IsLang(GUIButton(P.Controls[i]).Caption) )
						AddButton(GUIButton(P.Controls[i]), None, false, 4);
					else
						AddButton(GUIButton(P.Controls[i]), CapIcon(GUIButton(P.Controls[i]).Caption), false, 3);
				}
			}
	WScan();
}

// Раз в секунду: новые секции, флажки, заголовки таблиц, кнопки, вкладки.
function WScan()
{
	local int i;

	if ( WPage == None )
		return;
	WTree(WPage);
	if ( WTabs != None )
		for ( i = 0; i < WTabs.TabStack.Length; i++ )
			if ( WTabs.TabStack[i] != None )
				WTabs.TabStack[i].OnDraw = SkipDraw;
	if ( UT2K4PlayerLoginMenu(WPage) != None && WTabs != None )
		MakeVTabs();
}

// Всё, кроме секций, в панели смайлов — ниже на высоту подписи секции (один раз).
function DropUnderCaption(GUIMultiComponent P)
{
	local int i, j;
	local GUIComponent Co;

	for ( i = 0; i < P.Controls.Length; i++ )
	{
		Co = P.Controls[i];
		if ( Co == None || GUISectionBackground(Co) != None )
			continue;
		for ( j = 0; j < Moved.Length; j++ )
			if ( Moved[j] == Co )
				break;
		if ( j < Moved.Length )
			continue;
		Moved[Moved.Length] = Co;
		if ( Co.WinTop > 1.0 )
			Co.WinTop += 28;
		else
			Co.WinTop += 0.05;
	}
}

// Keep the native list if its data is unavailable to the optional adapter.
function HookStats(GUIVertList Li)
{
	local int i;
	local MHSkin S;

	if ( Li == StatList )
		return;
	if ( !ReadStats(Li) || StatName.Length != Li.ItemCount )
	{
		Log("ModernHUD: stats parse failed" @ StatName.Length @ Li.ItemCount);
		return;
	}
	for ( i = 0; i < Skinned.Length; i++ )
		if ( Skinned[i] == Li )
			return;
	S = new class'MHSkin';
	S.T = Li;
	S.Kind = 7;
	S.L = self;
	Li.OnDrawItem = S.DrawStat;
	Skins[Skins.Length] = S;
	Skinned[Skinned.Length] = Li;
	StatList = Li;
	Log("ModernHUD: stats hooked" @ StatName.Length);
}

function HookPerks(KFPerkSelectList Li)
{
	local int i;
	local MHSkin S;

	for ( i = 0; i < Skinned.Length; i++ )
		if ( Skinned[i] == Li )
			return;
	S = new class'MHSkin';
	S.T = Li;
	S.Kind = 10;
	S.L = self;
	Li.OnDrawItem = S.DrawPerk;
	Skins[Skins.Length] = S;
	Skinned[Skinned.Length] = Li;
}

function bool ReadStats(GUIComponent Li)
{
	local int i, Count, Value;
	local string Label;
	local byte Format;

	if ( StatReader == None )
		return false;
	Count = StatReader.static.StatCount(Li);
	StatName.Length = Count;
	StatVal.Length = Count;
	StatFmt.Length = Count;
	for ( i = 0; i < Count; i++ )
	{
		if ( !StatReader.static.ReadStat(Li, i, Label, Value, Format) )
			return false;
		StatName[i] = Label;
		StatVal[i] = string(Value);
		StatFmt[i] = Format;
	}
	return Count > 0;
}

// 1234567 -> «1 234 567»; формат 1 — время в секундах -> «12 ч 05 мин».
function string StatText(int i)
{
	local string T, R;
	local int V;

	if ( i >= StatVal.Length )
		return "";
	V = int(StatVal[i]);
	if ( i < StatFmt.Length && StatFmt[i] == 1 )
		return (V / 3600) @ HoursText @ Right("0" $ ((V / 60) % 60), 2) @ MinText;
	T = StatVal[i];
	while ( Len(T) > 3 )
	{
		R = " " $ Right(T, 3) $ R;
		T = Left(T, Len(T) - 3);
	}
	return T $ R;
}

function DiagDump(GUIComponent Co, int Depth)
{
	local int i;

	if ( Co == None || Depth > 3 )
		return;
	Log("ModernHUD: esc diag" @ Depth @ Co.Class.Name @ Co.Name @ int(Co.bVisible) @ int(Co.bBoundToParent) @ Co.WinLeft @ Co.WinTop
		@ "act" @ int(Co.ActualLeft()) @ int(Co.ActualTop()) @ int(Co.ActualWidth()) @ int(Co.ActualHeight()) @ Co.StyleName);
	if ( GUIMultiComponent(Co) != None && (Depth < 1 || GUITabControl(Co) != None || GUITabPanel(Co) != None) )
		for ( i = 0; i < GUIMultiComponent(Co).Controls.Length; i++ )
			DiagDump(GUIMultiComponent(Co).Controls[i], Depth + 1);
}

function bool DrawStatList(Canvas C, GUIComponent T)
{
	return false;
}

// Строка статистики: чередование тёмного фона, подпись слева приглушённо, значение справа светлым.
function DrawStatRow(Canvas C, GUIComponent T, int i, float X, float Y, float W, float H)
{
	local float XL, YL;
	local string V;

	if ( WPage != None && WPage.PlayerOwner() != None && WPage.PlayerOwner().Level.TimeSeconds > StatTime + 2 )
	{
		StatTime = WPage.PlayerOwner().Level.TimeSeconds;
		ReadStats(T);
	}
	if ( i < 0 || i >= StatName.Length )
		return;
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	Rect(C, X, Y + 1, W, H - 2, RGBA(18, 18, 21, 235));
	if ( i % 2 == 1 )
		Rect(C, X, Y + 1, W, H - 2, RGBA(255, 255, 255, 6));
	Rect(C, X, Y + H * 0.25, 2, H * 0.5, RGBA(Accent.R, Accent.G, Accent.B, 160));
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YL);
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(160, 162, 168, 255));
	C.SetPos(X + H * 0.5, Y + (H - YL) / 2);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, StatName[i], W * 0.62));
	V = StatText(i);
	C.StrLen(V, XL, YL);
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(240, 241, 244, 255));
	C.SetPos(X + W - XL - H * 0.5, Y + (H - YL) / 2);
	C.DrawTextClipped(V);
}

// Свои кнопки вкладок: по одной на вкладку + «Профиль» (если в панелях есть такая кнопка). Новые вкладки — дописываем.
function MakeVTabs()
{
	local int i, n;
	local GUIButton B;

	n = WTabs.TabStack.Length;
	if ( FindBtn(WPage, ProfileText) != None )
		n++;
	while ( VTabs.Length < n )
	{
		B = GUIButton(WPage.AddComponent("XInterface.GUIButton"));
		if ( B == None )
			return;
		B.Caption = "";
		B.OnClick = VTabClick;
		B.OnDraw = SkipDraw;
		B.bNeverFocus = true;
		B.bTabStop = false;
		B.bBoundToParent = false;
		B.bScaleToParent = false;
		VTabs[VTabs.Length] = B;
	}
	for ( i = 0; i < VTabs.Length; i++ )
	{
		if ( i < WTabs.TabStack.Length )
			VTabs[i].Tag = i;
		else
			VTabs[i].Tag = -1;
	}
}

function bool VTabClick(GUIComponent Sender)
{
	local GUIButton B;

	if ( Sender == None || WTabs == None )
		return true;
	if ( Sender.Tag >= 0 && Sender.Tag < WTabs.TabStack.Length )
		WTabs.ActivateTab(WTabs.TabStack[Sender.Tag], true);
	else
	{
		B = FindBtn(WPage, ProfileText);
		if ( B != None )
			B.OnClick(B);
	}
	return true;
}

function bool IsPri(string Cap)
{
	local int i;

	Cap = class'MHMainLook'.static.Upper(Cap);
	for ( i = 0; i < PriKey.Length; i++ )
		if ( InStr(Cap, PriKey[i]) >= 0 )
			return true;
	return false;
}

function bool IsFPx(GUIComponent C)
{
	local int i;

	for ( i = 0; i < FPx.Length; i++ )
		if ( FPx[i] == C )
			return true;
	return false;
}

function bool IsVTab(GUIComponent C)
{
	local int i;

	for ( i = 0; i < VTabs.Length; i++ )
		if ( VTabs[i] == C )
			return true;
	return false;
}

// Кнопка с подписью Cap где угодно в дереве окна (без учёта регистра).
function GUIButton FindBtn(GUIComponent C, string Cap)
{
	local int i;
	local GUIMultiComponent MC;
	local GUIButton R;

	if ( C == None )
		return None;
	if ( GUIButton(C) != None && GUITabButton(C) == None && GUIButton(C).Caption ~= Cap )
		return GUIButton(C);
	MC = GUIMultiComponent(C);
	if ( MC != None )
		for ( i = 0; i < MC.Controls.Length; i++ )
		{
			R = FindBtn(MC.Controls[i], Cap);
			if ( R != None )
				return R;
		}
	return None;
}

// Иконка вкладки по классу её панели (подписи у Sunrise могут быть и английскими).
function Material TabIcon(int i)
{
	local string N;

	if ( i < 0 )
		return Texture'MMIcoProfile';
	if ( WTabs.TabStack[i] == None || WTabs.TabStack[i].MyPanel == None )
		return Texture'MMIcoHex';
	N = Caps(string(WTabs.TabStack[i].MyPanel.Class.Name));
	if ( InStr(N, "PERK") >= 0 )
		return Texture'MMIcoHex';
	if ( InStr(N, "RULE") >= 0 )
		return Texture'BRIcoNews';
	if ( InStr(N, "SETTING") >= 0 || InStr(N, "OPTION") >= 0 )
		return Texture'MMIcoSettings';
	if ( InStr(N, "STAT") >= 0 )
		return Texture'STIcoGame';
	if ( InStr(N, "SMILE") >= 0 || InStr(N, "EMO") >= 0 || InStr(N, "SMILEY") >= 0 )
		return Texture'STIcoHud';
	if ( InStr(N, "NEWS") >= 0 || InStr(N, "HELP") >= 0 || InStr(N, "NEWB") >= 0 || InStr(N, "TIP") >= 0 )
		return Texture'BRIcoStar';
	if ( InStr(N, "PLAYER") >= 0 || InStr(N, "LOGIN") >= 0 || InStr(N, "CONTROL") >= 0 || InStr(N, "CHAT") >= 0 || InStr(N, "COMM") >= 0 )
		return Texture'BRIcoUsers';
	if ( InStr(N, "MAP") >= 0 || InStr(N, "VOTE") >= 0 )
		return Texture'BRIcoNet';
	return Texture'MMIcoHex';
}

// Раскладка Escape как в демке (#esc), каждый кадр до панелей (из WFrame): окно по центру, шапка с названием сервера и
// кнопками Sunrise справа (престиж, Discord, донат, форум, язык, крестик), вкладки KF — слева (ряд схлопнут),
// справа столбик своих вкладок и карточка игрока, внизу подвал: кнопки панели KF — слева и справа группами.
function VLayout(Canvas C)
{
	local float Top, BH, Gap, CX, P, R, BW, XL, YL, BHt;
	local int i;
	local GUIButton B, Px;
	local GUIComponent Pn;
	local int n;
	local float K;

	EscW = int(C.ClipX * 0.86);
	EscH = int(C.ClipY * 0.88);
	EscX = int((C.ClipX - EscW) / 2);
	EscY = int((C.ClipY - EscH) / 2);
	EscHH = int(C.ClipY * 0.078);
	EscFH = int(C.ClipY * 0.078);
	EscCW = int(EscW * 0.18);
	P = int(C.ClipY * 0.016);
	WPage.WinLeft = EscX / C.ClipX;
	WPage.WinTop = EscY / C.ClipY;
	WPage.WinWidth = EscW / C.ClipX;
	WPage.WinHeight = EscH / C.ClipY;
	if ( WHead != None )
	{
		WHead.bBoundToParent = false;
		WHead.bScaleToParent = false;
		WHead.WinLeft = EscX;
		WHead.WinTop = EscY;
		WHead.WinWidth = EscW;
		WHead.WinHeight = EscHH;
	}
	WTabs.bBoundToParent = false;
	WTabs.bScaleToParent = false;
	WTabs.WinLeft = EscX + P;
	WTabs.WinTop = EscY + EscHH + P * 0.6;
	WTabs.WinWidth = EscW - EscCW - P * 2;
	WTabs.WinHeight = EscH - EscHH - EscFH - P * 1.2;
	WTabs.TabHeight = 0.001;
	WTabs.bFillBackground = false;   // своя заливка вкладок KF — тёмный прямоугольник поверх шапки
	WTabs.BackgroundStyle = None;
	WTabs.BackgroundImage = None;
	// панели вкладок Sunrise привязаны к окну, а не к c_Main — ставим их на место c_Main
	for ( i = 0; i < WTabs.TabStack.Length; i++ )
		if ( WTabs.TabStack[i] != None && WTabs.TabStack[i].MyPanel != None )
		{
			Pn = WTabs.TabStack[i].MyPanel;
			Pn.bBoundToParent = false;
			Pn.bScaleToParent = false;
			Pn.WinLeft = WTabs.WinLeft;
			Pn.WinTop = WTabs.WinTop;
			Pn.WinWidth = WTabs.WinWidth;
			Pn.WinHeight = WTabs.WinHeight;
		}
	// столбик вкладок
	CX = EscX + EscW - EscCW;
	Top = EscY + EscHH + P * 0.6;
	BH = int(FMin(C.ClipY * 0.052, (EscH - EscHH - EscFH) * 0.7 / FMax(1, VTabs.Length)));
	Gap = int(BH * 0.06);
	for ( i = 0; i < VTabs.Length; i++ )
	{
		VTabs[i].WinLeft = CX;
		VTabs[i].WinTop = int(Top + i * BH);
		VTabs[i].WinWidth = EscCW;
		VTabs[i].WinHeight = BH - Gap;
	}
	// шапка: кнопки Sunrise справа налево, перед крестиком
	C.Font = F(C, "UT2SmallFont");
	BHt = int(EscHH * 0.5);
	R = EscX + EscW - P;
	// крестик справа в шапке, как в демке: у Escape Sunrise кнопка закрытия окна скрыта — показываем (или свою)
	// (b_ExitButton окна Sunrise не рисуется — всегда своя кнопка, последней в окне, поверх шапки)
	if ( EscClose == None )
	{
		EscClose = GUIButton(WPage.AddComponent("XInterface.GUIButton"));
		if ( EscClose != None )
		{
			EscClose.Caption = "";
			EscClose.OnClick = CloseClick;
			EscClose.OnDraw = CloseDraw;
			EscClose.bNeverFocus = true;
			EscClose.bTabStop = false;
			if ( CloseBtn != None )
				CloseBtn.bVisible = false;
			CloseBtn = EscClose;
		}
	}
	if ( CloseBtn != None )
	{
		CloseBtn.bVisible = true;
		CloseBtn.bAcceptsInput = true;
		CloseBtn.bBoundToParent = false;
		CloseBtn.bScaleToParent = false;
		CloseBtn.WinWidth = BHt;
		CloseBtn.WinHeight = BHt;
		CloseBtn.WinLeft = R - BHt;
		CloseBtn.WinTop = int(EscY + (EscHH - BHt) / 2);
		R = CloseBtn.WinLeft - P;
	}
	for ( i = HeadB.Length - 1; i >= 0; i-- )
	{
		B = HeadB[i];
		if ( B == None || !B.bVisible )
			continue;
		// короткие подписи, как в демке («ПЕРЕЙТИ НА САЙТ!» -> «САЙТ», «DONATE» -> «ДОНАТ»); вид — каждый кадр
		// (общий обход окна снова назначает кнопкам обычный вид): язык — «RU | EN», кроме престижа — без рамки
		B.Caption = HeadCap(B.Caption);
		if ( IsLang(B.Caption) )
			SetTone(B, 4);
		else if ( InStr(class'MHMainLook'.static.Upper(B.Caption), PrestKey) < 0 )
			SetTone(B, 3);
		else
			SetTone(B, 1);   // престиж — золотой рамкой
		C.StrLen(class'MHMainLook'.static.Upper(B.Caption), XL, YL);
		if ( IsLang(B.Caption) )
			BW = int(BHt * 2.6);
		else if ( i == 0 && HeadB[0] == B && InStr(class'MHMainLook'.static.Upper(B.Caption), PrestKey) >= 0 )
			BW = int(XL + BHt * 0.5 + BHt * 1.4);
		else
			BW = int(XL + BHt * 1.5);
		B.bBoundToParent = false;
		B.bScaleToParent = false;
		B.WinWidth = BW;
		B.WinHeight = BHt;
		B.WinLeft = R - BW;
		B.WinTop = int(EscY + (EscHH - BHt) / 2);
		R = B.WinLeft - int(P * 0.5);
	}
	EscHeadR = R;
	// подвал: свои кнопки-двойники для кнопок активной панели (Sunrise сам переставляет свои кнопки каждый кадр)
	Pn = None;
	if ( WTabs.ActiveTab != None )
		Pn = WTabs.ActiveTab.MyPanel;
	BHt = int(EscFH * 0.58);
	EscFootL = EscX + P;
	R = EscX + EscW - P;
	n = 0;
	for ( i = 0; i < FootB.Length; i++ )
	{
		B = FootB[i];
		if ( B == None )
			continue;
		B.OnDraw = SkipDraw;
		B.bAcceptsInput = false;
		if ( !B.bVisible || !IsIn(B, Pn) )
			continue;
		Px = FootPx(n++);
		if ( Px == None )
			break;
		FPxO[n - 1] = B;
		Px.Caption = B.Caption;
		Px.bVisible = true;
		if ( B.MenuState == MSAT_Disabled )
			Px.MenuState = MSAT_Disabled;
		else if ( Px.MenuState == MSAT_Disabled )
			Px.MenuState = MSAT_Blurry;
		FPxS[n - 1].Ico = CapIcon(B.Caption);
		FPxS[n - 1].Tone = FootTone[FootK[i]];
		FPxSide[n - 1] = FootS[i];
	}
	for ( i = n; i < FPx.Length; i++ )
		FPx[i].bVisible = false;
	// не влезают в ряд — ужимаем все (кнопка сама уберёт иконку и обрежет подпись)
	K = 0;
	for ( i = 0; i < n; i++ )
	{
		C.StrLen(class'MHMainLook'.static.Upper(FPx[i].Caption), XL, YL);
		K += XL + BHt * 2.0 + int(P * 0.4);
	}
	K = FClamp((EscW - 2 * P - P * 2) / FMax(1, K), 0.4, 1.0);
	for ( i = 0; i < n; i++ )
		if ( FPxSide[i] == 0 )
		{
			FootPlace(C, FPx[i], EscFootL, BHt, false, K);
			EscFootL += FPx[i].WinWidth + int(P * 0.4);
		}
	for ( i = n - 1; i >= 0; i-- )
		if ( FPxSide[i] != 0 )
		{
			FootPlace(C, FPx[i], R, BHt, true, K);
			R = FPx[i].WinLeft - int(P * 0.4);
		}
	// вкладка «Настройки сервера» Sunrise — строки в две колонки, как в демке
	if ( Pn != None && InStr(Caps(string(Pn.Class.Name)), "USERSETTING") >= 0 )
		OptLayout(C, GUIMultiComponent(Pn));
	else
	{
		OptN = 0;
		// Кнопки живут на странице, а не внутри вкладки; скрываем при переключении вкладок.
		for ( i = 0; i < 32; i++ )
			if ( OptBtn[i] != None )
				OptBtn[i].bVisible = false;
	}
	VoiceTab = UT2K4Tab_MidGameVoiceChat(Pn);
	if ( VoiceTab != None )
		VoiceLayout(C, VoiceTab);
	else if ( KFTab_MidGamePerks(Pn) != None )
		PerksLayout(C, KFTab_MidGamePerks(Pn));
	else if ( GUIMultiComponent(Pn) != None && OptN == 0 && InStr(Caps(string(Pn.Class.Name)), "STATS") < 0 )
		CaptionFit(C, GUIMultiComponent(Pn));
	if ( Pn != None && InStr(Caps(string(Pn.Class.Name)), "STATS") >= 0 && GUIMultiComponent(Pn) != None )
		for ( i = 0; i < GUIMultiComponent(Pn).Controls.Length; i++ )
		{
			B = GUIButton(GUIMultiComponent(Pn).Controls[i]);
			if ( GUISectionBackground(GUIMultiComponent(Pn).Controls[i]) != None )
				FullPanel(GUIMultiComponent(Pn).Controls[i], Pn);
			else if ( B == None )
				GUIMultiComponent(Pn).Controls[i].OnDraw = SkipDraw;
		}
}

// «Перки» в Escape (KFTab_MidGamePerks, у Sunrise SRTab_MidGamePerks): элементы стоят под старое окно — текст эффектов
// налезал на подпись секции, кнопка выбора перка (b_Save) пряталась под списком. Своя раскладка, как в профиле:
// слева секция со списком и под ней кнопка на всю ширину колонки, справа эффекты (55%) и требования до уровня.
function PerksLayout(Canvas C, KFTab_MidGamePerks T)
{
	local float X, Y, W, H, G, Cap, LW, BH, RX, RW, EH, In;

	X = T.ActualLeft();
	Y = T.ActualTop();
	W = T.ActualWidth();
	H = T.ActualHeight();
	G = int(C.ClipY * 0.012);
	Cap = int(C.ClipY * 0.04);
	In = int(C.ClipY * 0.006);
	LW = int(W * 0.48);
	BH = 0;
	if ( T.b_Save != None && T.b_Save.bVisible )
		BH = int(C.ClipY * 0.045);
	Place(T.i_BGPerks, X, Y, LW, H - BH - G * int(BH > 0));
	if ( T.lb_PerkSelect != None )
		Place(T.lb_PerkSelect, X + In, Y + Cap, LW - In * 2, H - BH - G * int(BH > 0) - Cap - In);
	if ( BH > 0 )
		Place(T.b_Save, X, Y + H - BH, LW, BH);
	RX = X + LW + G;
	RW = W - LW - G;
	EH = int(H * 0.55);
	Place(T.i_BGPerkEffects, RX, Y, RW, EH);
	Place(T.lb_PerkEffects, RX + In * 2, Y + Cap, RW - In * 3, EH - Cap - In);
	Place(T.i_BGPerkNextLevel, RX, Y + EH + G, RW, H - EH - G);
	Place(T.lb_PerkProgress, RX + In, Y + EH + G + Cap, RW - In * 2, H - EH - G - Cap - In);
}

// Правила, «Новичку», «Связь» и др.: списки и тексты стоят от верха своей секции — прямо на её подписи (правила
// поверх «ПРАВИЛА СЕРВЕРА», ники поверх «ИГРОКИ»). Опускаем их под подпись (высота — как в DrawSection).
function CaptionFit(Canvas C, GUIMultiComponent Pn)
{
	local int i, j;
	local GUISectionBackground SB;
	local GUIComponent Co;
	local float XL, YL, Cap, SY, SB2, CX;

	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YL);
	Cap = int(YL * 2.0);
	for ( i = 0; i < Pn.Controls.Length; i++ )
	{
		SB = GUISectionBackground(Pn.Controls[i]);
		if ( SB == None || !SB.bVisible || SB.Caption == "" || SB.bNoCaption )
			continue;
		SY = SB.ActualTop();
		SB2 = SY + SB.ActualHeight();
		// элементы раскладывает сама секция (AlignStack, каждый кадр — «Связь»): отступ сверху под подпись
		if ( SB.AlignStack.Length > 0 )
		{
			// элементы раскладывает сама секция («Связь»): отступ сверху под подпись. Строки списков игроков всё
			// равно рисуются на подписи (внутренний MyList стоит в абсолютных координатах и перестановка не помогла)
			// — не решено, см. MENU_HANDOFF.md
			SB.ImageOffset[1] = FMax(SB.ImageOffset[1], Cap - SB.TopPadding * SB.ActualHeight());
			continue;
		}
		for ( j = 0; j < Pn.Controls.Length; j++ )
		{
			Co = Pn.Controls[j];
			if ( GUIListBoxBase(Co) == None || !Co.bVisible )
				continue;
			CX = Co.ActualLeft() + Co.ActualWidth() / 2;
			if ( CX < SB.ActualLeft() || CX > SB.ActualLeft() + SB.ActualWidth() )
				continue;
			if ( Co.ActualTop() < SY - 2 || Co.ActualTop() >= SY + Cap - 1 || Co.ActualTop() > SB2 )
				continue;
			Place(Co, Co.ActualLeft(), SY + Cap, Co.ActualWidth(), FMax(YL, FMin(Co.ActualTop() + Co.ActualHeight(), SB2 - 2) - SY - Cap));
		}
	}
}

function Place(GUIComponent Co, float X, float Y, float W, float H)
{
	if ( Co == None )
		return;
	Co.bBoundToParent = false;
	Co.bScaleToParent = false;
	Co.WinLeft = X;
	Co.WinTop = Y;
	Co.WinWidth = W;
	Co.WinHeight = H;
}

function FullPanel(GUIComponent Co, GUIComponent Pn)
{
	Co.bBoundToParent = false;
	Co.bScaleToParent = false;
	Co.WinLeft = Pn.ActualLeft();
	Co.WinTop = Pn.ActualTop();
	Co.WinWidth = Pn.ActualWidth();
	Co.WinHeight = Pn.ActualHeight();
}

// «Настройки сервера» Sunrise (SRMTab_UserSettings): флажки — строками в две колонки на всю вкладку, подпись и пояснение
// рисуем сами (DrawOpts), переключатель справа. Секцию растягиваем на всю вкладку.
function OptLayout(Canvas C, GUIMultiComponent Pn)
{
	local int i, Rows;
	local float X, Y, W, H, Pd, Cap, CWd, RH, CH;
	local GUIComponent Co;
	local GUIButton B;

	if ( Pn == None )
		return;
	X = Pn.ActualLeft();
	Y = Pn.ActualTop();
	W = Pn.ActualWidth();
	H = Pn.ActualHeight();
	Pd = int(C.ClipY * 0.018);
	Cap = int(C.ClipY * 0.06);
	OptN = 0;
	for ( i = 0; i < Pn.Controls.Length; i++ )
	{
		Co = Pn.Controls[i];
		if ( GUISectionBackground(Co) != None )
		{
			Co.bBoundToParent = false;
			Co.bScaleToParent = false;
			Co.WinLeft = X;
			Co.WinTop = Y;
			Co.WinWidth = W;
			Co.WinHeight = H;
		}
		else if ( moCheckBox(Co) != None && Co.bVisible && OptN < ArrayCount(OptCo) )
			OptCo[OptN++] = moCheckBox(Co);
	}
	if ( OptN == 0 )
	{
		for ( i = 0; i < ArrayCount(OptBtn); i++ )
			if ( OptBtn[i] != None )
				OptBtn[i].bVisible = false;
		return;
	}
	Rows = (OptN + 1) / 2;
	CWd = int((W - Pd * 3) / 2);
	RH = int(FMin((H - Cap - Pd) / Rows, C.ClipY * 0.085));
	CH = int(FMin(RH * 0.55, C.ClipY * 0.034));
	for ( i = 0; i < OptN; i++ )
	{
		OptX[i] = X + Pd + (i % 2) * (CWd + Pd);
		OptY[i] = Y + Cap + (i / 2) * RH;
		OptW[i] = CWd;
		OptH[i] = RH;
		OptCo[i].bBoundToParent = false;
		OptCo[i].bScaleToParent = false;
		OptCo[i].WinLeft = OptX[i];
		OptCo[i].WinTop = int(OptY[i] + (RH - CH) / 2);
		OptCo[i].WinWidth = CWd;
		OptCo[i].WinHeight = CH;
		if ( OptCo[i].MyLabel != None )
			OptCo[i].MyLabel.OnDraw = SkipDraw;
		// Подпись и подсказка занимают всю строку, а исходный checkbox — только CH.
		// Отдельная прозрачная кнопка принимает клик по всей нарисованной строке.
		B = OptBtn[i];
		if ( B == None )
		{
			// Sunrise SetButtonPositions обрабатывает кнопки панели при её отрисовке.
			// Зоны размещаем на странице, отдельно от серверной панели.
			B = GUIButton(WPage.AddComponent("ModernHUD.MHOptionHit"));
			if ( B != None )
			{
				B.Caption = "";
				B.Tag = i;
				B.OnClick = OptClick;
				B.OnDraw = SkipDraw;
				B.bNeverFocus = true;
				B.bTabStop = false;
				B.bBoundToParent = false;
				B.bScaleToParent = false;
				OptBtn[i] = B;
			}
		}
		if ( B != None )
		{
			B.Tag = i;
			B.bVisible = true;
			Place(B, OptX[i], OptY[i], OptW[i], OptH[i]);
		}
		if ( OptCo[i].MyCheckBox != None && OptCo[i].MenuState != MSAT_Disabled )
		{
			OptCo[i].MyCheckBox.bAcceptsInput = false;
		}
	}
	for ( i = OptN; i < ArrayCount(OptBtn); i++ )
		if ( OptBtn[i] != None )
			OptBtn[i].bVisible = false;
}
function bool OptClick(GUIComponent Sender)
{
	local int i;
	if ( Sender == None )
		return true;
	i = Sender.Tag;
	Log("ModernHUD: option input sender=" $ Sender.Name @ "tag=" $ i @ "count=" $ OptN
		@ "mouse=" $ int(Controller.MouseX) $ "," $ int(Controller.MouseY));
	return ToggleServerOption(i);
}

// MHKeeper получает мышь до GUI и обрабатывает только левую колонку этой
// вкладки: невидимые кнопки страницы в текущем Sunrise не всегда получают input.
function bool HandleServerOptionMouse(float MX, float MY)
{
	local int i;
	local GUIComponent Pn;
	if ( WPage == None || Controller == None || Controller.ActivePage != WPage
		|| WTabs == None || WTabs.ActiveTab == None )
		return false;
	Pn = WTabs.ActiveTab.MyPanel;
	if ( Pn == None || InStr(Caps(string(Pn.Class.Name)), "USERSETTING") < 0 )
		return false;
	for ( i = 0; i < OptN; i += 2 )
		if ( MX >= OptX[i] && MX < OptX[i] + OptW[i]
			&& MY >= OptY[i] && MY < OptY[i] + OptH[i] )
		{
			Log("ModernHUD: option mouse hit" @ i @ "mouse=" $ int(MX) $ "," $ int(MY));
			ToggleServerOption(i);
			return true;
		}
	return false;
}

function bool ToggleServerOption(int i)
{
	local moCheckBox Ch;
	if ( i < 0 || i >= OptN || i >= ArrayCount(OptCo) )
		return true;
	Ch = OptCo[i];
	if ( Ch == None || Ch.MyCheckBox == None )
		return true;
	if ( Ch.bValueReadOnly || Ch.MyCheckBox.MenuState == MSAT_Disabled || Ch.MenuState == MSAT_Disabled )
	{
		Log("ModernHUD: server option blocked" @ i @ Ch.Name @ "readOnly=" $ Ch.bValueReadOnly
			@ "optionState=" $ Ch.MenuState @ "buttonState=" $ Ch.MyCheckBox.MenuState);
		return true;
	}
	Ch.Checked(!Ch.IsChecked());
	Log("ModernHUD: server option clicked" @ i @ Ch.Name @ Ch.IsChecked());
	return true;
}

// Подписи строк «Настроек сервера»: название, под ним пояснение (Hint), линия снизу, под мышью — подсветка.
function DrawOpts(Canvas C)
{
	local int i;
	local float XL, YL, YS, TY, MW;
	local string S, Hn;
	local bool bHot;

	for ( i = 0; i < OptN; i++ )
	{
		if ( OptCo[i] == None || !OptCo[i].bVisible )
			continue;
		bHot = (OptBtn[i] != None && OptBtn[i].MenuState == MSAT_Watched) || OptCo[i].MenuState == MSAT_Watched || (OptCo[i].MyCheckBox != None && OptCo[i].MyCheckBox.MenuState == MSAT_Watched);
		if ( bHot )
			Rect(C, OptX[i] - 6, OptY[i], OptW[i] + 12, OptH[i] - 1, RGBA(255, 255, 255, 8));
		Rect(C, OptX[i], OptY[i] + OptH[i] - 1, OptW[i], 1, RGBA(255, 255, 255, 18));
		S = OptCo[i].Caption;
		if ( OptCo[i].MyLabel != None && OptCo[i].MyLabel.Caption != "" )
			S = OptCo[i].MyLabel.Caption;
		Hn = OptCo[i].Hint;
		if ( Left(Hn, Len(IfOnText)) ~= IfOnText )
		{
			Hn = Mid(Hn, Len(IfOnText));
			while ( Left(Hn, 1) == " " )
				Hn = Mid(Hn, 1);
			Hn = class'MHMainLook'.static.Upper(Left(Hn, 1)) $ Mid(Hn, 1);
		}
		MW = OptW[i] - OptCo[i].ActualHeight() * 2.6;
		C.Font = F(C, "UT2SmallFont");
		C.StrLen("Ag", XL, YS);
		C.Font = F(C, "UT2MenuFont");
		C.StrLen("Ag", XL, YL);
		if ( Hn == "" || YL + YS > OptH[i] * 0.95 )
		{
			if ( YL > OptH[i] * 0.8 )
			{
				C.Font = F(C, "UT2SmallFont");
				YL = YS;
			}
			TY = OptY[i] + (OptH[i] - YL) / 2;
			Hn = "";
		}
		else
			TY = OptY[i] + (OptH[i] - YL - YS) / 2;
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(232, 234, 236, 255));
		if ( bHot )
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(255, 255, 255, 255));
		C.SetPos(OptX[i], TY);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, S, MW));
		if ( Hn != "" )
		{
			C.Font = F(C, "UT2SmallFont");
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(124, 127, 134, 255));
			C.SetPos(OptX[i], TY + YL);
			C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, Hn, MW));
		}
	}
}

// Двойник кнопки подвала номер k (создаётся по мере надобности).
function GUIButton FootPx(int k)
{
	local GUIButton B;

	while ( FPx.Length <= k )
	{
		B = GUIButton(WPage.AddComponent("XInterface.GUIButton"));
		if ( B == None )
			return None;
		B.Caption = "";
		B.OnClick = FootPxClick;
		B.bNeverFocus = true;
		B.bTabStop = false;
		B.bBoundToParent = false;
		B.bScaleToParent = false;
		AddButton(B, None);
		FPxS[FPx.Length] = Skins[Skins.Length - 1];
		FPx[FPx.Length] = B;
		FPxO[FPxO.Length] = None;
		FPxSide[FPxSide.Length] = 0;
		Log("ModernHUD: esc foot proxy" @ FPx.Length @ B);
	}
	return FPx[k];
}

function bool FootPxClick(GUIComponent Sender)
{
	local int i;

	for ( i = 0; i < FPx.Length; i++ )
		if ( FPx[i] == Sender && FPxO[i] != None )
			return FPxO[i].OnClick(FPxO[i]);
	return true;
}

function FootPlace(Canvas C, GUIButton B, float X, float H, bool bRight, float K)
{
	local float XL, YL;

	C.StrLen(class'MHMainLook'.static.Upper(B.Caption), XL, YL);
	B.bBoundToParent = false;
	B.bScaleToParent = false;
	B.WinWidth = int((XL + H * 2.0) * K);
	B.WinHeight = H;
	B.WinTop = int(EscY + EscH - EscFH + (EscFH - H) / 2);
	if ( bRight )
		B.WinLeft = X - B.WinWidth;
	else
		B.WinLeft = X;
}

// Co лежит в дереве P.
function bool IsIn(GUIComponent Co, GUIComponent P)
{
	while ( Co != None && P != None )
	{
		if ( Co == P )
			return true;
		Co = Co.MenuOwner;
	}
	return false;
}

// Кнопка подвала Escape: по подписи (FootKey — начала слов, заглавными) — сторона и тон. -1 — не подвал.
function int FootIdx(string Cap)
{
	local int i;

	Cap = class'MHMainLook'.static.Upper(Cap);
	for ( i = 0; i < FootKey.Length; i++ )
		if ( Left(Cap, Len(FootKey[i])) == FootKey[i] )
			return i;
	return -1;
}

function AddFoot(GUIButton B, int k)
{
	local int i;

	for ( i = 0; i < FootB.Length; i++ )
		if ( FootB[i] == B )
			return;
	// порядок в подвале — как в таблице FootKey
	for ( i = 0; i < FootB.Length; i++ )
		if ( FootK[i] > k )
			break;
	FootB.Insert(i, 1);
	FootS.Insert(i, 1);
	FootK.Insert(i, 1);
	FootB[i] = B;
	FootS[i] = FootSide[k];
	FootK[i] = k;
	Log("ModernHUD: esc foot" @ B.Caption @ k @ FootSide[k] @ B.MenuOwner);
}

// Шапка: иконка в рамке, название сервера, под ним карта, волна и игроки (как в демке).
function bool WHeader(Canvas C)
{
	local float X, Y, W, H, S, TX, XL, YL, YS, MaxW;
	local string T, Sub;
	local PlayerController PC;
	local KFGameReplicationInfo G;
	local bool bEsc;
	local int n, k;

	X = WHead.ActualLeft();
	Y = WHead.ActualTop();
	W = WHead.ActualWidth();
	H = WHead.ActualHeight();
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	Rect(C, X, Y, W, H, RGBA(10, 10, 12, 140));
	Rect(C, X, Y + H - 1, W, 1, RGBA(255, 255, 255, 22));
	S = int(H * 0.56);
	TX = X + int(H * 0.3);
	Rect(C, TX, Y + (H - S) / 2, S, S, RGBA(Accent.R, Accent.G, Accent.B, 40));
	Frame(C, TX, Y + (H - S) / 2, S, S, Accent);
	C.DrawColor = Mix(Accent, RGBA(255, 255, 255, 255), 0.25);
	C.SetPos(TX + S * 0.2, Y + (H - S) / 2 + S * 0.2);
	C.DrawTile(Texture'MMIcoHex', S * 0.6, S * 0.6, 0, 0, 128, 128);
	TX += S + int(H * 0.25);
	// до кнопок шапки — только у Escape; у голосования, выбора персонажа и сообщений кнопок нет (EscHeadR = 0,
	// заголовок ужимался до «Вы..»), там — до крестика
	bEsc = UT2K4PlayerLoginMenu(WPage) != None;
	if ( bEsc && EscHeadR > TX )
		MaxW = FMax(40, EscHeadR - TX - H * 0.3);
	else
		MaxW = FMax(40, X + W - TX - H * 1.2);
	T = class'MHMainLook'.static.NoColor(class'MHMainLook'.static.Upper(WHead.Caption));
	// Escape: короткое имя сервера, как в демке («SUNRISE · HZD»): длинное не влезало до кнопок шапки
	if ( bEsc )
		T = ShortServer(class'MHMainLook'.static.NoColor(WHead.Caption));
	PC = WPage.PlayerOwner();
	Sub = "";
	if ( PC != None && bEsc )
	{
		if ( PC.Level.Title != "" && PC.Level.Title != "Untitled" )
			Sub = PC.Level.Title;
		else
			Sub = PC.GetURLMap();
		G = KFGameReplicationInfo(PC.GameReplicationInfo);
		if ( G != None )
		{
			if ( G.FinalWave > 0 )
				Sub = Sub $ "  |  " $ WaveText @ Min(G.WaveNumber + 1, G.FinalWave) $ " / " $ G.FinalWave;
			// только игроки: в PRIArray и зрители (у Sunrise всегда WebAdmin и ChatterSpectator — было «Игроки 3» одному)
			n = 0;
			for ( k = 0; k < G.PRIArray.Length; k++ )
				if ( G.PRIArray[k] != None && !G.PRIArray[k].bOnlySpectator )
					n++;
			Sub = Sub $ "  |  " $ PlayersText @ n;
		}
	}
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YS);
	C.Font = F(C, "UT2MenuFont");
	C.StrLen("Ag", XL, YL);
	if ( YL + YS > H * 0.92 )
	{
		C.Font = F(C, "UT2SmallFont");
		YL = YS;
	}
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(244, 245, 247, 255));
	if ( Sub == "" )
	{
		// одна строка — по центру шапки
		C.SetPos(TX, Y + (H - YL) / 2);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, T, MaxW));
		return true;
	}
	C.SetPos(TX, Y + (H - YL - YS) / 2);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, T, MaxW));
	C.Font = F(C, "UT2SmallFont");
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(TX, Y + (H - YL - YS) / 2 + YL);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, Sub, MaxW));
	return true;
}

function SetTone(GUIButton B, int T)
{
	local int i;

	for ( i = 0; i < Skins.Length; i++ )
		if ( Skins[i].T == B )
		{
			Skins[i].Tone = T;
			if ( T == 4 )
				Skins[i].Ico = None;
		}
}

// Выбор персонажа Sunrise (SRModelSelect): фильтр «Show: All / Stock / Custom / категории». Пункты переводим вместе
// со строками страницы AllText/StockText/CustomText — если Sunrise сравнивает текст пункта с ними, сравнение не ломается.
function RaceTr(moComboBox Co)
{
	local int i, k;
	local string Old, NewT;
	local GUIList L;

	if ( Co.MyComboBox == None || Co.MyComboBox.List == None )
		return;
	L = Co.MyComboBox.List;
	for ( k = 0; k < 3; k++ )
	{
		Old = WPage.GetPropertyText(RaceProp[k]);
		if ( Old == "" || Old == RaceRu[k] )
			continue;
		WPage.SetPropertyText(RaceProp[k], RaceRu[k]);
		for ( i = 0; i < L.Elements.Length; i++ )
			if ( L.Elements[i].Item == Old )
				L.Elements[i].Item = RaceRu[k];
		if ( Co.GetText() == Old )
		{
			NewT = RaceRu[k];
			Co.MyComboBox.Edit.SetText(NewT);
		}
	}
}

function bool IsLang(string Cap)
{
	Cap = class'MHMainLook'.static.Upper(Cap);
	return InStr(Cap, "ENGLISH") >= 0 || InStr(Cap, "РУССК") >= 0 || InStr(Cap, "RUSSIAN") >= 0;
}

function string HeadCap(string Cap)
{
	local string U;

	U = class'MHMainLook'.static.Upper(Cap);
	if ( InStr(U, "САЙТ") >= 0 )
		return SiteText;
	if ( U == "DONATE" )
		return DonateText;
	return Cap;
}

// «SUNRISE PROJECT- HellZombieDrive [40 lvl]+5 new perks [v.1065]» -> «SUNRISE · HZD»; «… KF-Masters […]» ->
// «SUNRISE · KF-MASTERS». Бренд — первое слово до «-», имя — до «[»; слитное длинное имя — по заглавным буквам.
function string ShortServer(string S)
{
	local int i;
	local string Br, Nm, Ac, Ch;

	S = Repl(S, Chr(160), " ");
	i = InStr(S, "-");
	if ( i <= 0 )
		return class'MHMainLook'.static.Upper(S);
	Br = Left(S, i);
	Nm = Mid(S, i + 1);
	while ( Left(Br, 1) == " " )
		Br = Mid(Br, 1);
	if ( InStr(Br, " ") > 0 )
		Br = Left(Br, InStr(Br, " "));
	if ( InStr(Nm, "[") >= 0 )
		Nm = Left(Nm, InStr(Nm, "["));
	while ( Left(Nm, 1) == " " )
		Nm = Mid(Nm, 1);
	while ( Right(Nm, 1) == " " )
		Nm = Left(Nm, Len(Nm) - 1);
	if ( Nm == "" )
		return class'MHMainLook'.static.Upper(Br);
	if ( Len(Nm) > 10 && InStr(Nm, " ") < 0 && InStr(Nm, "-") < 0 )
	{
		Ac = "";
		for ( i = 0; i < Len(Nm); i++ )
		{
			Ch = Mid(Nm, i, 1);
			if ( Ch >= "A" && Ch <= "Z" )
				Ac = Ac $ Ch;
		}
		if ( Len(Ac) >= 2 )
			Nm = Ac;
	}
	return class'MHMainLook'.static.Upper(Br $ " · " $ Nm);
}

// Карточка игрока внизу столбика вкладок: иконка перка, ник, перк и уровень, полоса прокачки (янтарь).
function DrawPlayerCard(Canvas C)
{
	local PlayerController PC;
	local KFPlayerReplicationInfo PRI;
	local float X, Y, W, H, S, XL, YL, TX, Pr, LY;
	local Material M;
	local string Pk, Lv;

	PC = WPage.PlayerOwner();
	if ( PC == None || KFPlayerReplicationInfo(PC.PlayerReplicationInfo) == None )
		return;
	PRI = KFPlayerReplicationInfo(PC.PlayerReplicationInfo);
	// автор 03.11: ник и перк не влезали, значка перка не было (OnHUDIcon у перков Sunrise пустой) — карточка выше,
	// значок ступени как в «Перках» (PerkIcon), ник / перк / уровень — по строке
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YL);
	W = EscCW - int(EscCW * 0.1);
	H = int(FMax(YL * 3.4 + 10, EscFH * 1.3));
	X = EscX + EscW - EscCW + int(EscCW * 0.05);
	Y = EscY + EscH - EscFH - H - int(EscFH * 0.15);
	C.Style = 5;
	Rect(C, X, Y, W, H, RGBA(22, 22, 26, 235));
	Frame(C, X, Y, W, H, RGBA(255, 255, 255, 22));
	Pk = PerkOf(PRI, Lv);
	M = PerkIcon(Pk, Lv);
	S = int(FMin(H - 14, W * 0.32));
	TX = X + 8;
	if ( M != None )
	{
		C.DrawColor = RGBA(255, 255, 255, 255);
		C.SetPos(X + 6, Y + (H - 6 - S) / 2);
		C.DrawTile(M, S, S, 0, 0, M.MaterialUSize(), M.MaterialVSize());
		TX = X + 6 + S + 6;
	}
	LY = Y + (H - 6 - YL * 3) / 2;
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(242, 243, 246, 255));
	C.SetPos(TX, LY);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, class'MHMainLook'.static.NoColor(PRI.PlayerName), X + W - TX - 4));
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(200, 202, 208, 255));
	C.SetPos(TX, LY + YL);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, Pk, X + W - TX - 4));
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(TX, LY + YL * 2);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, Lv, X + W - TX - 4));
	// полоса — доля уровня до 40 (точный прогресс Sunrise в PRI не передаётся)
	Pr = FClamp(float(PRI.ClientVeteranSkillLevel) / 40.0, 0, 1);
	Rect(C, X + 6, Y + H - 5, W - 12, 2, RGBA(255, 255, 255, 30));
	Rect(C, X + 6, Y + H - 5, (W - 12) * Pr, 2, RGBA(255, 184, 64, 255));
}

// ---------- «Статистика» как в демке: четыре плитки и строки в две колонки ----------

// Подпись строки статистики: Sunrise (из списка) или своя (без сервера Sunrise подписи пустые).
function string StatLabel(int i)
{
	if ( i < StatName.Length && StatName[i] != "" )
		return StatName[i];
	if ( i < StatDef.Length )
		return StatDef[i];
	return "";
}

function float StatF(int i)
{
	if ( i < StatVal.Length )
		return float(StatVal[i]);
	return 0;
}

// Крупное число для плитки: 48 213, 92,4 млн, 611 ч.
function string ShortNum(float V, bool bTime)
{
	local int A, B;

	if ( bTime )
		return int(V / 3600) @ HoursText;
	if ( V >= 1000000 )
	{
		A = int(V / 1000000);
		B = int((V - A * 1000000.0) / 100000);
		return A $ "," $ B @ MlnText;
	}
	return Group(string(int(V)));
}

function string Group(string T)
{
	local string R;

	while ( Len(T) > 3 )
	{
		R = " " $ Right(T, 3) $ R;
		T = Left(T, Len(T) - 3);
	}
	return T $ R;
}

function DrawStats(Canvas C, GUIComponent Pn)
{
	local float X, Y, W, H, Pd, TW, TH, RY, RH, CW2, XL, YL, YS, V;
	local int i, k, n, Rows;
	local string S;
	local array<int> Idx;

	if ( StatList != None && WPage.PlayerOwner() != None && WPage.PlayerOwner().Level.TimeSeconds > StatTime + 2 )
	{
		StatTime = WPage.PlayerOwner().Level.TimeSeconds;
		ReadStats(StatList);
	}
	X = Pn.ActualLeft();
	Y = Pn.ActualTop();
	W = Pn.ActualWidth();
	H = Pn.ActualHeight();
	Pd = int(C.ClipY * 0.018);
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	// плитки: убито зедов, весь урон (сумма видов урона), вылечено, время в игре
	TW = int((W - Pd * 5) / 4);
	TH = int(C.ClipY * 0.11);
	RY = Y + int(C.ClipY * 0.06);
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YS);
	for ( k = 0; k < 4; k++ )
	{
		X = Pn.ActualLeft() + Pd + k * (TW + Pd);
		Rect(C, X, RY, TW, TH, RGBA(22, 22, 26, 235));
		Frame(C, X, RY, TW, TH, RGBA(255, 255, 255, 20));
		if ( k == 0 )
		{
			S = StatLabel(0);
			V = StatF(0);
		}
		else if ( k == 1 )
		{
			S = DmgText;
			V = 0;
			for ( i = 0; i < StatDmg.Length; i++ )
				V += StatF(StatDmg[i]);
		}
		else if ( k == 2 )
		{
			S = StatLabel(12);
			V = StatF(12);
		}
		else
		{
			S = StatLabel(23);
			V = StatF(23);
		}
		C.Font = F(C, "UT2SmallFont");
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(130, 132, 138, 255));
		C.SetPos(X + Pd, RY + Pd * 0.7);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, class'MHMainLook'.static.Upper(S), TW - Pd * 2));
		C.Font = F(C, "UT2LargeFont");
		C.StrLen("0", XL, YL);
		if ( YL > TH - YS - Pd * 1.6 )
			C.Font = F(C, "UT2MenuFont");
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(245, 246, 248, 255));
		C.SetPos(X + Pd, RY + Pd * 0.7 + YS * 1.15);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, ShortNum(V, k == 3), TW - Pd * 2));
		if ( k == 3 )
			Rect(C, X, RY + TH - 2, TW, 2, RGBA(255, 184, 64, 200));
		else
			Rect(C, X, RY + TH - 2, TW, 2, RGBA(Accent.R, Accent.G, Accent.B, 200));
	}
	// строки: всё, кроме плиток
	for ( i = 0; i < Max(StatVal.Length, StatDef.Length); i++ )
		if ( i != 0 && i != 12 && i != 23 && StatLabel(i) != "" )
			Idx[Idx.Length] = i;
	n = Idx.Length;
	if ( n == 0 )
		return;
	Rows = (n + 1) / 2;
	RY += TH + Pd;
	CW2 = int((W - Pd * 3) / 2);
	RH = FMax(YS * 1.1, (Pn.ActualTop() + H - Pd - RY) / Rows);
	RH = FMin(RH, YS * 2.0);
	C.Font = F(C, "UT2SmallFont");
	for ( i = 0; i < n; i++ )
	{
		k = Idx[i];
		X = Pn.ActualLeft() + Pd + (i / Rows) * (CW2 + Pd);
		Y = RY + (i % Rows) * RH;
		if ( Y + RH > Pn.ActualTop() + H )
			break;
		Rect(C, X, Y + RH - 1, CW2, 1, RGBA(255, 255, 255, 16));
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(214, 216, 220, 255));
		C.SetPos(X, Y + (RH - YS) / 2);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, StatLabel(k), CW2 * 0.66));
		S = StatText(k);
		if ( S == "" )
			S = "0";
		C.StrLen(S, XL, YL);
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(160, 162, 168, 255));
		C.SetPos(X + CW2 - XL, Y + (RH - YS) / 2);
		C.DrawTextClipped(S);
	}
}

// ---------- «Перки»: строки списка карточками (значок ступени, имя, уровень, полоса прокачки янтарём) ----------

function DrawPerkRow(Canvas C, GUIComponent T, int i, float X, float Y, float W, float H, bool bSel)
{
	local KFPerkSelectList Li;
	local float S, P, TX, XL, YL, YS, BarW;
	local Material M;
	local string N;
	local bool bHot;

	Li = KFPerkSelectList(T);
	if ( Li == None || i < 0 || i >= Li.PerkName.Length )
		return;
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	P = int(H * 0.1);
	H -= P;
	bHot = Li.MouseOverIndex == i;
	Rect(C, X, Y, W, H, RGBA(22, 22, 26, 235));
	if ( bSel )
	{
		Rect(C, X, Y, W, H, RGBA(Accent.R, Accent.G, Accent.B, 26));
		Rect(C, X, Y, 3, H, Accent);
		Frame(C, X, Y, W, H, RGBA(Accent.R, Accent.G, Accent.B, 120));
	}
	else if ( bHot )
		Frame(C, X, Y, W, H, RGBA(255, 255, 255, 60));
	else
		Frame(C, X, Y, W, H, RGBA(255, 255, 255, 18));
	S = int(H * 0.8);
	N = "";
	if ( i < Li.PerkLevelString.Length )
		N = Li.PerkLevelString[i];
	M = PerkIcon(Li.PerkName[i], N);
	if ( M != None )
	{
		C.DrawColor = RGBA(255, 255, 255, 255);
		C.SetPos(X + H * 0.12, Y + (H - S) / 2);
		C.DrawTile(M, S, S, 0, 0, M.MaterialUSize(), M.MaterialVSize());
	}
	TX = X + H * 0.12 + S + H * 0.18;
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YS);
	C.Font = F(C, "UT2MenuFont");
	C.StrLen("Ag", XL, YL);
	if ( YL + YS + 6 > H )
	{
		C.Font = F(C, "UT2SmallFont");
		YL = YS;
	}
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(242, 243, 246, 255));
	C.SetPos(TX, Y + H * 0.04);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, Li.PerkName[i], X + W - TX - H * 0.2));
	C.Font = F(C, "UT2SmallFont");
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(TX, Y + H * 0.04 + YL);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, N, X + W - TX - H * 0.2));
	// полоса прокачки — свой цвет (янтарь), не акцент
	BarW = X + W - TX - H * 0.25;
	// ниже строки текста с зазором (раньше полоса лезла на строку уровня)
	Rect(C, TX, Y + H - H * 0.12, BarW, 3, RGBA(255, 255, 255, 30));
	if ( i < Li.PerkProgress.Length )
		Rect(C, TX, Y + H - H * 0.12, BarW * FClamp(Li.PerkProgress[i], 0, 1), 3, RGBA(255, 184, 64, 255));
}

// Значок перка Sunrise: по имени (рус./англ.) — база иконки, по уровню — ступень (каждые 5 уровней, 40 — Master,
// престиж 250+ — Elite).
function Material PerkIcon(string Name, string Lv)
{
	local int i, L, Pr, j;
	local string B, Tier, U;
	local Material PerkMaterial;

	U = class'MHMainLook'.static.Upper(Name);
	B = "";
	for ( i = 0; i < PerkKey.Length && i < PerkBase.Length; i++ )
		if ( InStr(U, PerkKey[i]) >= 0 )
		{
			B = PerkBase[i];
			break;
		}
	if ( B == "" )
		return Material(DynamicLoadObject("KillingFloor2HUD.Perk_Icons.No_Perk_Icon", class'Material', true));
	L = 0;
	Pr = 0;
	j = InStr(Lv, "Lv ");
	if ( j >= 0 )
		L = int(Mid(Lv, j + 3));
	j = InStr(Lv, "Pr ");
	if ( j >= 0 )
		Pr = int(Mid(Lv, j + 3));
	if ( Pr >= 250 )
		Tier = "Elite";
	else if ( L >= 40 )
		Tier = "Master";
	else
		Tier = TierName[Clamp((Max(L, 1) - 1) / 5, 0, 7)];
	PerkMaterial = class'MHPerkArt'.static.Find(B, Tier);
	if ( PerkMaterial != None )
		return PerkMaterial;
	if ( B ~= "Saboteur" && Tier ~= "Red" )
		Tier = "1Red";
	return Material(DynamicLoadObject("Masters_perk_T.Icons.Perk_" $ B $ "_" $ Tier, class'Material', true));
}

// Столбик вкладок: тёмные плашки, иконка и подпись, у активной — подсветка и полоса акцента слева.
function DrawVTabs(Canvas C)
{
	local int i;
	local GUIButton B;
	local float X, Y, W, H, S, XL, YL;
	local string Cap;
	local bool bOn, bHot;

	for ( i = 0; i < VTabs.Length; i++ )
	{
		B = VTabs[i];
		X = B.WinLeft;
		Y = B.WinTop;
		W = B.WinWidth;
		H = B.WinHeight;
		bOn = B.Tag >= 0 && B.Tag < WTabs.TabStack.Length && WTabs.TabStack[B.Tag] == WTabs.ActiveTab;
		bHot = B.MenuState == MSAT_Watched || B.MenuState == MSAT_Pressed;
		Rect(C, X, Y, W, H, RGBA(18, 18, 21, 235));
		if ( bOn )
		{
			Rect(C, X, Y, W, H, RGBA(Accent.R, Accent.G, Accent.B, 30));
			Rect(C, X, Y, 3, H, Accent);
		}
		else if ( bHot )
			Rect(C, X, Y, W, H, RGBA(255, 255, 255, 12));
		if ( B.Tag >= 0 && B.Tag < WTabs.TabStack.Length )
			Cap = class'MHMainLook'.static.Upper(WTabs.TabStack[B.Tag].Caption);
		else
			Cap = class'MHMainLook'.static.Upper(ProfileText);
		S = int(H * 0.5);
		if ( bOn )
			C.DrawColor = Mix(Accent, RGBA(255, 255, 255, 255), 0.25);
		else
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
		C.SetPos(X + H * 0.3, Y + (H - S) / 2);
		C.DrawTile(TabIcon(B.Tag), S, S, 0, 0, 128, 128);
		C.Font = F(C, "UT2SmallFont");
		Cap = class'MHSetSkin'.static.FitS(C, Cap, W - S - H * 0.75);
		C.StrLen(Cap, XL, YL);
		if ( bOn || bHot )
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(242, 243, 246, 255));
		else
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(160, 162, 168, 255));
		C.SetPos(X + H * 0.3 + S + H * 0.25, Y + (H - YL) / 2);
		C.DrawTextClipped(Cap);
	}
}

// Перевод подписи по таблице (точное совпадение без учёта регистра, пробелы по краям не важны).
function string Tr(string S)
{
	local int i;
	local string T;

	T = S;
	while ( Left(T, 1) == " " )
		T = Mid(T, 1);
	while ( Right(T, 1) == " " )
		T = Left(T, Len(T) - 1);
	for ( i = 0; i < TrFrom.Length; i++ )
		if ( T ~= TrFrom[i] )
			return TrTo[i];
	return S;
}

// Иконка кнопки Escape по подписи (Настройки, Сервера, Отключиться, …).
function Material CapIcon(string Cap)
{
	local int i;

	for ( i = 0; i < BtnCap.Length && i < BtnIco.Length; i++ )
		if ( Cap ~= BtnCap[i] )
			return BtnIco[i];
	return None;
}

function WTree(GUIComponent C)
{
	local int i, k;
	local GUIMultiComponent MC;
	local string N;

	if ( C == None || C == self )
		return;
	// перевод английских подписей (голосование за карты и т. п.)
	if ( GUIMultiColumnList(C) != None )
		for ( i = 0; i < GUIMultiColumnList(C).ColumnHeadings.Length; i++ )
			GUIMultiColumnList(C).ColumnHeadings[i] = Tr(GUIMultiColumnList(C).ColumnHeadings[i]);
	else if ( GUIMenuOption(C) != None )
	{
		if ( moComboBox(C) != None && string(WPage.Class.Name) ~= "SRModelSelect" )
			RaceTr(moComboBox(C));
		GUIMenuOption(C).Caption = Tr(GUIMenuOption(C).Caption);
		if ( GUIMenuOption(C).MyLabel != None )
			GUIMenuOption(C).MyLabel.Caption = Tr(GUIMenuOption(C).MyLabel.Caption);
	}
	else if ( GUILabel(C) != None )
		GUILabel(C).Caption = Tr(GUILabel(C).Caption);
	else if ( GUIButton(C) != None && GUITabButton(C) == None )
		GUIButton(C).Caption = Tr(GUIButton(C).Caption);
	// «Профиль» внизу Escape — теперь вкладка справа
	if ( UT2K4PlayerLoginMenu(WPage) != None && GUIButton(C) != None && GUIButton(C).Caption ~= ProfileText && C.bVisible )
	{
		C.SetVisibility(false);
		return;
	}
	// статистика Sunrise: свои строки (тёмные, подпись приглушённо, значение светлым) вместо чёрного на сером
	if ( C.IsA('SRStatList') && GUIVertList(C) != None && StatList != C )
	{
		StatList = C;
		StatReader = class<MHHealthReader>(DynamicLoadObject("ModernHUDM.MHServerHealth", class'Class', true));
	}
	// перки: строки списка — карточками
	if ( KFPerkSelectList(C) != None )
		HookPerks(KFPerkSelectList(C));
	// печатная машинка: аккуратный курсор вместо квадрата (MHSettingsLook.DrawTeletype)
	if ( GUIScrollText(C) != None )
		AddSkin(C, 14);
	// требования до уровня: у KF текст в 2 строки крупным шрифтом, вторая уходила под полосу
	if ( KFPerkProgressList(C) != None )
		HookReq(KFPerkProgressList(C));
	// смайлы Sunrise: картинки стоят от верха панели и закрывают подпись секции «ТЕГИ СМАЙЛОВ» — опускаем
	if ( InStr(Caps(string(C.Class.Name)), "SMIL") >= 0 && GUIMultiComponent(C) != None )
		DropUnderCaption(GUIMultiComponent(C));
	if ( GUITabControl(C) != None && WTabs == None )
	{
		WTabs = GUITabControl(C);
		WTabs.OnRendered = WTabsDraw;
	}
	else if ( GUISectionBackground(C) != None )
		AddSkin(C, 1);
	else if ( GUICheckBoxButton(C) != None )
		AddSkin(C, 2);
	else if ( GUIMultiColumnListHeader(C) != None )
		AddSkin(C, 4);
	else if ( GUIButton(C) != None && GUITabButton(C) == None && C != CloseBtn && !IsVTab(C) && !IsFPx(C) )
	{
		// только обычные кнопки: у полос прокрутки, списков, спиннеров, ползунков свои стили
		N = Caps(string(C.Class.Name));
		if ( InStr(N, "SCROLL") < 0 && InStr(N, "COMBO") < 0 && InStr(N, "SPIN") < 0 && InStr(N, "GRIP") < 0
			&& InStr(N, "SLIDER") < 0 && InStr(N, "ARROW") < 0 && InStr(N, "CLOSE") < 0 && GUIButton(C).Caption != "" )
			{
				k = -1;
				if ( UT2K4PlayerLoginMenu(WPage) != None )
					k = FootIdx(GUIButton(C).Caption);
				if ( k >= 0 )
					AddFoot(GUIButton(C), k);
				else if ( IsPri(GUIButton(C).Caption) )
					AddButton(GUIButton(C), Texture'MMIcoHex', true);
				else
					AddButton(GUIButton(C), CapIcon(GUIButton(C).Caption));
			}
	}
	MC = GUIMultiComponent(C);
	if ( MC != None )
		for ( i = 0; i < MC.Controls.Length; i++ )
			WTree(MC.Controls[i]);
}

// Профиль: затемнение, окно по центру с шапкой (иконка, «ПРОФИЛЬ», подзаголовок) и подвалом; панель и подвал KF —
// внутри окна. Рисуем в OnPreDraw страницы: у KFProfilePage нет своего фона, рисунок остаётся под панелью.
function bool ProfPre(Canvas C)
{
	local KFProfilePage PP;
	local float X, Y, W, H, HdP, FtP, S, TX, XL, YL, YS;

	PP = KFProfilePage(WPage);
	if ( PP == None )
		return false;
	Accent = class'MHMainLook'.static.AccentColor();
	W = int(C.ClipX * 0.9);
	H = int(C.ClipY * 0.92);
	X = int((C.ClipX - W) / 2);
	Y = int((C.ClipY - H) / 2);
	HdP = int(C.ClipY * 0.07);
	FtP = int(C.ClipY * 0.065);
	C.Style = 5;
	bSeeThru = true;   // профиль — тем же «стеклом», что Escape
	Rect(C, 0, 0, C.ClipX, C.ClipY, RGBA(0, 0, 0, GlassDim));
	Rect(C, X, Y, W, H, RGBA(14, 14, 16, GlassWin));
	Frame(C, X - 1, Y - 1, W + 2, H + 2, RGBA(255, 255, 255, 26));
	C.DrawColor = RGBA(Accent.R, Accent.G, Accent.B, 230);
	C.SetPos(X + W / 2, Y);
	C.DrawTile(Texture'MHGradH', W / 2, 2, 0, 0, 256, 4);
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHGradH', W / 2, 2, 256, 0, -256, 4);
	Rect(C, X, Y + HdP - 1, W, 1, RGBA(255, 255, 255, 22));
	Rect(C, X, Y + H - FtP, W, 1, RGBA(255, 255, 255, 22));
	S = int(HdP * 0.56);
	TX = X + int(HdP * 0.3);
	Rect(C, TX, Y + (HdP - S) / 2, S, S, RGBA(Accent.R, Accent.G, Accent.B, 40));
	Frame(C, TX, Y + (HdP - S) / 2, S, S, Accent);
	C.DrawColor = Mix(Accent, RGBA(255, 255, 255, 255), 0.25);
	C.SetPos(TX + S * 0.2, Y + (HdP - S) / 2 + S * 0.2);
	C.DrawTile(Texture'MMIcoProfile', S * 0.6, S * 0.6, 0, 0, 128, 128);
	TX += S + int(HdP * 0.25);
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YS);
	C.Font = F(C, "UT2MenuFont");
	C.StrLen("Ag", XL, YL);
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(244, 245, 247, 255));
	C.SetPos(TX, Y + (HdP - YL - YS) / 2);
	C.DrawTextClipped(TitleProfile);
	C.Font = F(C, "UT2SmallFont");
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(TX, Y + (HdP - YL - YS) / 2 + YL);
	C.DrawTextClipped(SubProfile);
	if ( PP.ProfilePanel != None )
	{
		PP.ProfilePanel.bBoundToParent = false;
		PP.ProfilePanel.bScaleToParent = false;
		PP.ProfilePanel.WinLeft = X + int(C.ClipY * 0.01);
		PP.ProfilePanel.WinTop = Y + HdP + int(C.ClipY * 0.008);
		PP.ProfilePanel.WinWidth = W - int(C.ClipY * 0.02);
		PP.ProfilePanel.WinHeight = H - HdP - FtP - int(C.ClipY * 0.016);
	}
	FixSpinny(C, PP.ProfilePanel);
	if ( PP.t_Footer != None )
	{
		PP.t_Footer.bBoundToParent = false;
		PP.t_Footer.bScaleToParent = false;
		PP.t_Footer.WinLeft = X;
		PP.t_Footer.WinTop = Y + H - FtP;
		PP.t_Footer.WinWidth = W;
		PP.t_Footer.WinHeight = FtP;
		PP.t_Footer.OnDraw = SkipFootBg;
	}
	return false;
}

// 3D-модель профиля: KFTab_Profile.Opened поворачивает её вместе с PlayerOwner().Rotation — у мёртвого камера
// смотрит на тело сверху, и модель лежала (автор 03.11). Каждый кадр ставим её вертикально по камере, лицом к ней;
// поворот мышью (OnSpinnyDudeCapturedMouseMove меняет Yaw) копим в SpinYaw.
function FixSpinny(Canvas C, KFTab_Profile T)
{
	local vector CP, X, Y, Z, NX;
	local rotator CR;
	local int D;
	local float A;

	if ( T == None || T.SpinnyDude == None )
		return;
	if ( T.SpinnyDude != SpinLast )
	{
		SpinLast = T.SpinnyDude;
		SpinYaw = 0;
	}
	else if ( T.SpinnyDude.Rotation != SpinSet )
	{
		D = (T.SpinnyDude.Rotation.Yaw - SpinSet.Yaw) & 65535;
		if ( D > 32768 )
			D -= 65536;
		SpinYaw += D;
	}
	C.GetCameraLocation(CP, CR);
	GetAxes(CR, X, Y, Z);
	A = float(SpinYaw) * PI / 32768.0;
	NX = -X * Cos(A) - Y * Sin(A);
	SpinSet = OrthoRotation(NX, Z Cross NX, Z);
	T.SpinnyDude.SetRotation(SpinSet);
}

function bool ProfDraw(Canvas C)
{
	ProfPre(C);
	return true;
}

// Подвал профиля: свою рамку KF не рисуем (кнопки подвала рисуются сами — false, детей не прячем).
function bool SkipFootBg(Canvas C)
{
	return false;
}

// Фон окна: тёмная панель, тонкая рамка, сверху линия акцента (к краям гаснет).
function bool WFrame(Canvas C)
{
	local float X, Y, W, H;

	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	// «Стекло» (автор 03.11: «залито чёрным, не видно зедов»; «чтобы везде одинаково»): Escape — в лобби и в бою —
	// и профиль: экран слегка затемнён (GlassDim), окно (GlassWin) и секции (GlassSec) полупрозрачные. Середина между
	// демкой (экран −60% с размытием, окно 93%) и первым вариантом (окно 59%) — размытия в KF нет. Окна поверх окон
	// (голосование, выбор персонажа, вопросы) плотные: сквозь них проступал бы Escape.
	bSeeThru = UT2K4PlayerLoginMenu(WPage) != None;
	if ( UT2K4PlayerLoginMenu(WPage) != None && WTabs != None && VTabs.Length > 0 )
	{
		VLayout(C);
		Rect(C, 0, 0, C.ClipX, C.ClipY, RGBA(0, 0, 0, GlassDim));
	}
	if ( MapVotingPage(WPage) != None )
		VoteLayout(C, MapVotingPage(WPage));
	X = WPage.ActualLeft();
	Y = WPage.ActualTop();
	W = WPage.ActualWidth();
	H = WPage.ActualHeight();
	if ( bSeeThru )
		Rect(C, X, Y, W, H, RGBA(14, 14, 16, GlassWin));
	else
		Rect(C, X, Y, W, H, RGBA(14, 14, 16, 252));
	if ( UT2K4PlayerLoginMenu(WPage) != None && VTabs.Length > 0 )
	{
		// столбик вкладок — чуть светлее, подвал — линия сверху
		Rect(C, EscX + EscW - EscCW, EscY + EscHH, EscCW, EscH - EscHH - EscFH, RGBA(255, 255, 255, 6));
		Rect(C, EscX + EscW - EscCW, EscY + EscHH, 1, EscH - EscHH - EscFH, RGBA(255, 255, 255, 18));
		Rect(C, EscX, EscY + EscH - EscFH, EscW, 1, RGBA(255, 255, 255, 22));
	}
	Frame(C, X - 1, Y - 1, W + 2, H + 2, RGBA(255, 255, 255, 26));
	C.DrawColor = RGBA(Accent.R, Accent.G, Accent.B, 230);
	C.SetPos(X + W / 2, Y);
	C.DrawTile(Texture'MHGradH', W / 2, 2, 0, 0, 256, 4);
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHGradH', W / 2, 2, 256, 0, -256, 4);
	if ( VoiceTab != None && UT2K4PlayerLoginMenu(WPage) != None && WTabs != None && WTabs.ActiveTab != None
		&& WTabs.ActiveTab.MyPanel == VoiceTab )
		DrawVoice(C, VoiceTab);
	return true;
}

// ---------- «Связь» как в демке (#esc:voice) ----------
// Слева — игроки карточками: значок перка, ник, перк, пинг палочками, три переключателя «текст / выкрики / голос»
// (красный — запрещено). Справа — параметры выбранного игрока (флажки KF, среди них «Запретить доступ») и зрители.
// Данные — из вкладки KF: li_Players (в строке — PlayerID), ChatList (запреты), PRIArray (перк, пинг). Щелчок по
// карточке выделяет игрока в li_Players (KF загружает его запреты во флажки), по переключателю — ещё и переключает
// флажок (KF применяет запрет). Секции и списки KF не рисуются, щелчки ловят прозрачные кнопки VBtn.
function VoiceLayout(Canvas C, UT2K4Tab_MidGameVoiceChat V)
{
	local float X, Y, W, H, G, LW, RX, RW, XL, YL, Cap, RH, TS, ScrollW;
	local int i, k, n, Count;
	local GUIButton B;

	if ( V == None || Controller == None )
		return;
	if ( VoiceSource == None )
	{
		VoiceSource = V;
		OriginalVoicePreDraw = V.OnPreDraw;
		V.OnPreDraw = VoicePreDraw;
	}
	if ( !bVoiceKeyHooked && WPage != None )
	{
		OriginalVoicePageKey = WPage.OnKeyEvent;
		WPage.OnKeyEvent = VoicePageKey;
		bVoiceKeyHooked = true;
	}
	X = V.ActualLeft();
	Y = V.ActualTop();
	W = V.ActualWidth();
	H = V.ActualHeight();
	G = int(C.ClipY * 0.016);
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YL);
	Cap = int(YL * 2.0);
	LW = int(W * 0.62);
	RX = X + LW + G;
	RW = W - LW - G;
	RH = int(FMax(YL * 2.7, C.ClipY * 0.06));
	VoiceX = X;
	VoiceY = Y;
	VoiceH = H;
	VoiceRX = RX;
	VoiceRW = RW;
	VoiceRH = RH;
	VoiceCap = Cap;
	// списки и их секции KF — не рисуем (данные остаются)
	if ( V.sb_Players != None )
		V.sb_Players.OnDraw = SkipDraw;
	if ( V.sb_Specs != None )
		V.sb_Specs.OnDraw = SkipDraw;
	if ( V.lb_Players != None )
	{
		V.lb_Players.OnDraw = SkipDraw;
		V.lb_Players.bAcceptsInput = false;
	}
	if ( V.lb_Specs != None )
	{
		V.lb_Specs.OnDraw = SkipDraw;
		V.lb_Specs.bAcceptsInput = false;
	}
	// параметры выбранного игрока — справа сверху (флажки раскладывает сама секция)
	Place(V.sb_Options, RX, Y, RW, int(H * 0.5));
	// прозрачные кнопки: на каждого игрока — карточка и 3 переключателя
	Count = 0;
	if ( V.li_Players != None )
		Count = Min(V.li_Players.ItemCount, V.li_Players.Elements.Length);
	n = Min(Count, Max(0, int((H - Cap) / (RH + 4))));
	VoiceTop = Clamp(VoiceTop, 0, Max(0, Count - n));
	ScrollW = FMax(12, int(C.ClipY * 0.016));
	if ( Count > n && n > 0 )
	{
		if ( VoiceScroll == None )
		{
			VoiceScroll = GUIVertScrollBar(V.AddComponent("XInterface.GUIVertScrollBar"));
			if ( VoiceScroll != None )
				VoiceScroll.PositionChanged = VoicePositionChanged;
		}
		if ( VoiceScroll != None )
		{
			VoiceScroll.bVisible = true;
			Place(VoiceScroll, X + LW - ScrollW, Y + Cap, ScrollW, H - Cap);
			VoiceScroll.ItemCount = Count;
			VoiceScroll.ItemsPerPage = n;
			VoiceScroll.BigStep = n;
			VoiceScroll.CurPos = VoiceTop;
			VoiceScroll.AlignThumb();
			LW -= ScrollW + 4;
		}
	}
	else if ( VoiceScroll != None )
		VoiceScroll.bVisible = false;
	VoiceW = LW;
	VoiceRowIDs.Length = n;
	TS = int(RH * 0.56);
	for ( i = 0; i < n; i++ )
	{
		VoiceRowIDs[i] = V.li_Players.Elements[VoiceTop + i].ExtraStrData;
		for ( k = 0; k < 4; k++ )
		{
			B = VoiceBtn(V, i * 4 + k);
			if ( B == None )
				return;
			B.bVisible = true;
			if ( k == 0 )
				Place(B, X, Y + Cap + i * (RH + 4), LW - (TS + 4) * 3 - int(RH * 0.3), RH);
			else
				Place(B, X + LW - int(RH * 0.2) - (TS + 4) * (4 - k), Y + Cap + i * (RH + 4) + (RH - TS) / 2, TS, TS);
		}
	}
	for ( i = n * 4; i < VBtn.Length; i++ )
		VBtn[i].bVisible = false;
	VoiceN = n;
	SpecX = RX;
	SpecY = Y + int(H * 0.5) + G;
	SpecW = RW;
	SpecH = Y + H - SpecY;
	SpecRH = FMax(1, YL * 1.3);
	Count = 0;
	if ( V.li_Specs != None )
		Count = Min(V.li_Specs.ItemCount, V.li_Specs.Elements.Length);
	SpecN = Min(Count, Max(0, int((SpecH - Cap) / SpecRH)));
	SpecTop = Clamp(SpecTop, 0, Max(0, Count - SpecN));
	if ( Count > SpecN && SpecN > 0 )
	{
		if ( SpecScroll == None )
		{
			SpecScroll = GUIVertScrollBar(V.AddComponent("XInterface.GUIVertScrollBar"));
			if ( SpecScroll != None )
				SpecScroll.PositionChanged = SpecPositionChanged;
		}
		if ( SpecScroll != None )
		{
			SpecScroll.bVisible = true;
			Place(SpecScroll, RX + RW - ScrollW, SpecY + Cap, ScrollW, SpecH - Cap);
			SpecScroll.ItemCount = Count;
			SpecScroll.ItemsPerPage = SpecN;
			SpecScroll.BigStep = SpecN;
			SpecScroll.CurPos = SpecTop;
			SpecScroll.AlignThumb();
			SpecW -= ScrollW + 4;
		}
	}
	else if ( SpecScroll != None )
		SpecScroll.bVisible = false;
	SpecRowIDs.Length = SpecN;
	for ( i = 0; i < SpecN; i++ )
	{
		SpecRowIDs[i] = V.li_Specs.Elements[SpecTop + i].ExtraStrData;
		B = SpectatorBtn(V, i);
		if ( B == None )
			return;
		B.bVisible = true;
		Place(B, RX, SpecY + Cap + i * SpecRH, SpecW, SpecRH);
	}
	for ( i = SpecN; i < SpecBtn.Length; i++ )
		SpecBtn[i].bVisible = false;
}

function VoicePositionChanged(int NewPos)
{
	if ( VoiceTab != None && VoiceTab.li_Players != None )
		VoiceTop = Clamp(NewPos, 0, Max(0, Min(VoiceTab.li_Players.ItemCount,
			VoiceTab.li_Players.Elements.Length) - VoiceN));
}

function SpecPositionChanged(int NewPos)
{
	if ( VoiceTab != None && VoiceTab.li_Specs != None )
		SpecTop = Clamp(NewPos, 0, Max(0, Min(VoiceTab.li_Specs.ItemCount,
			VoiceTab.li_Specs.Elements.Length) - SpecN));
}

// KF's FillPlayerLists remembers selected players but clears the spectator ID.
// Keep the same selected identity across its refresh, without invoking OnChange
// a second time or applying any chat restrictions while drawing.
function bool VoicePreDraw(Canvas C)
{
	local string ID;
	local int i;
	local GUIList Li;
	local bool Result;

	if ( VoiceSource != None && VoiceSource.li_Specs != None && VoiceSource.li_Specs.IsValid() )
		ID = VoiceSource.li_Specs.GetExtra();
	Result = OriginalVoicePreDraw(C);
	if ( ID == "" || VoiceSource == None )
		return Result;
	Li = VoiceSource.li_Specs;
	i = VoiceIndex(Li, ID);
	if ( i < 0 )
	{
		Li = VoiceSource.li_Players;
		i = VoiceIndex(Li, ID);
	}
	if ( i >= 0 )
	{
		Li.SilentSetIndex(i);
		if ( !VoiceSource.PlayerIDIsMine(int(ID)) )
			Li.CheckLinkedObjects(Li);
	}
	return Result;
}

function bool VoicePageKey(out byte Key, out byte State, float Delta)
{
	if ( VoiceWheel(Key, State, Delta) )
		return true;
	return OriginalVoicePageKey(Key, State, Delta);
}

function bool VoiceWheel(out byte Key, out byte State, float Delta)
{
	local Interactions.EInputKey InputKey;
	local int Step;

	if ( State != 3 || Controller == None || Controller.ActivePage != WPage
		|| VoiceTab == None || WTabs == None || WTabs.ActiveTab == None
		|| WTabs.ActiveTab.MyPanel != VoiceTab )
		return false;
	InputKey = EInputKey(Key);
	if ( InputKey == IK_MouseWheelUp )
		Step = -1;
	else if ( InputKey == IK_MouseWheelDown )
		Step = 1;
	else
		return false;
	if ( Controller.MouseX >= VoiceX && Controller.MouseX < VoiceX + VoiceW
		&& Controller.MouseY >= VoiceY + VoiceCap && Controller.MouseY < VoiceY + VoiceH )
	{
		VoicePositionChanged(VoiceTop + Step);
		return true;
	}
	if ( Controller.MouseX >= SpecX && Controller.MouseX < SpecX + SpecW
		&& Controller.MouseY >= SpecY + VoiceCap && Controller.MouseY < SpecY + SpecH )
	{
		SpecPositionChanged(SpecTop + Step);
		return true;
	}
	return false;
}

// Resolve the identity that was actually drawn; joining/leaving players may
// reorder the native lists between drawing a row and receiving its click.
function int VoiceIndex(GUIList Li, string ID)
{
	local int i;
	if ( Li == None || ID == "" )
		return -1;
	for ( i = 0; i < Li.ItemCount && i < Li.Elements.Length; i++ )
		if ( Li.Elements[i].ExtraStrData == ID )
			return i;
	return -1;
}

function GUIButton SpectatorBtn(UT2K4Tab_MidGameVoiceChat V, int k)
{
	local GUIButton B;
	while ( SpecBtn.Length <= k )
	{
		B = GUIButton(V.AddComponent("XInterface.GUIButton"));
		if ( B == None )
			return None;
		B.Tag = SpecBtn.Length;
		B.Caption = "";
		B.OnClick = SpectatorClick;
		B.OnDraw = SkipDraw;
		B.OnKeyEvent = VoiceWheel;
		B.bNeverFocus = true;
		B.bTabStop = false;
		SpecBtn[SpecBtn.Length] = B;
	}
	return SpecBtn[k];
}

function bool SpectatorClick(GUIComponent Sender)
{
	local int i;
	if ( Sender == None || VoiceTab == None || VoiceTab.li_Specs == None
		|| Sender.Tag < 0 || Sender.Tag >= SpecRowIDs.Length )
		return true;
	i = VoiceIndex(VoiceTab.li_Specs, SpecRowIDs[Sender.Tag]);
	if ( i >= 0 )
		VoiceTab.li_Specs.SetIndex(i); // Native ListChange -> LoadRestrictions.
	return true;
}

function GUIButton VoiceBtn(UT2K4Tab_MidGameVoiceChat V, int k)
{
	local GUIButton B;

	while ( VBtn.Length <= k )
	{
		B = GUIButton(V.AddComponent("XInterface.GUIButton"));
		if ( B == None )
			return None;
		B.Caption = "";
		B.Tag = VBtn.Length;
		B.OnClick = VoiceClick;
		B.OnDraw = SkipDraw;
		B.OnKeyEvent = VoiceWheel;
		B.bNeverFocus = true;
		B.bTabStop = false;
		B.bBoundToParent = false;
		B.bScaleToParent = false;
		VBtn[VBtn.Length] = B;
	}
	return VBtn[k];
}

function bool VoiceClick(GUIComponent Sender)
{
	local int i, k;
	local moCheckBox Ch;
	local UT2K4Tab_MidGameVoiceChat V;

	V = VoiceTab;
	if ( Sender == None || V == None || V.li_Players == None || Sender.Tag < 0 )
		return true;
	i = Sender.Tag / 4;
	k = Sender.Tag % 4;
	if ( i >= VoiceRowIDs.Length )
		return true;
	i = VoiceIndex(V.li_Players, VoiceRowIDs[i]);
	if ( i < 0 )
		return true;
	V.li_Players.SetIndex(i);   // OnChange -> ListChange: запреты этого игрока во флажках
	if ( k == 0 || VoiceMine(V, i) )
		return true;
	if ( k == 1 )
		Ch = V.ch_NoText;
	else if ( k == 2 )
		Ch = V.ch_NoSpeech;
	else
		Ch = V.ch_NoVoiceChat;
	if ( Ch != None && Ch.MyCheckBox != None && !Ch.bValueReadOnly
		&& Ch.MenuState != MSAT_Disabled && Ch.MyCheckBox.MenuState != MSAT_Disabled )
		Ch.Checked(!Ch.IsChecked());   // OnChange флажка -> InternalOnChange KF применяет запрет
	return true;
}

function bool VoiceMine(UT2K4Tab_MidGameVoiceChat V, int i)
{
	local PlayerController PC;

	if ( WPage == None || V == None || V.li_Players == None
		|| i < 0 || i >= V.li_Players.Elements.Length )
		return true;
	PC = WPage.PlayerOwner();
	return PC == None || PC.PlayerReplicationInfo == None
		|| V.li_Players.Elements[i].ExtraStrData == string(PC.PlayerReplicationInfo.PlayerID);
}

function PlayerReplicationInfo VoicePRI(string ID)
{
	local GameReplicationInfo G;
	local int i;

	if ( WPage == None || WPage.PlayerOwner() == None )
		return None;
	G = WPage.PlayerOwner().GameReplicationInfo;
	if ( G == None )
		return None;
	for ( i = 0; i < G.PRIArray.Length; i++ )
		if ( G.PRIArray[i] != None && string(G.PRIArray[i].PlayerID) == ID )
			return G.PRIArray[i];
	return None;
}

// Перк игрока: имя и «Lv N Pr M» (PrestigeLevel — у SRPlayerReplicationInfo, читаем текстом).
function string PerkOf(PlayerReplicationInfo P, out string Lv)
{
	local KFPlayerReplicationInfo K;
	local string N;

	Lv = "";
	K = KFPlayerReplicationInfo(P);
	if ( K == None || K.ClientVeteranSkill == None )
		return "";
	Lv = "Lv " $ K.ClientVeteranSkillLevel;
	N = K.GetPropertyText("PrestigeLevel");
	if ( N != "" )
		Lv = Lv $ " Pr " $ N;
	return K.ClientVeteranSkill.default.VeterancyName;
}

function DrawVoice(Canvas C, UT2K4Tab_MidGameVoiceChat V)
{
	local int i, j, k, Row, Bars, Ping;
	local float X, Y, W, RH, S, TS, TX, XL, YL, YS, BX;
	local string ID, Pk, Lv, Nm;
	local PlayerReplicationInfo P;
	local Material M;
	local bool bMine, bOff;
	local Color PC, Col;

	if ( V == None )
		return;
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	X = VoiceX;
	W = VoiceW;
	RH = VoiceRH;
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YS);
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(X + 2, VoiceY + (VoiceCap - YS) / 2);
	C.DrawTextClipped(VoiceHead);
	TS = int(RH * 0.56);
	for ( Row = 0; Row < VoiceN; Row++ )
	{
		i = VoiceTop + Row;
		if ( V.li_Players == None || i >= V.li_Players.ItemCount || i >= V.li_Players.Elements.Length )
			break;
		Y = VoiceY + VoiceCap + Row * (RH + 4);
		ID = V.li_Players.Elements[i].ExtraStrData;
		P = VoicePRI(ID);
		bMine = VoiceMine(V, i);
		Rect(C, X, Y, W, RH, RGBA(22, 22, 26, 235));
		if ( V.li_Players.Index == i )
		{
			Rect(C, X, Y, W, RH, RGBA(Accent.R, Accent.G, Accent.B, 22));
			Rect(C, X, Y, 3, RH, Accent);
			Frame(C, X, Y, W, RH, RGBA(Accent.R, Accent.G, Accent.B, 110));
		}
		else if ( Row * 4 < VBtn.Length && VBtn[Row * 4].MenuState == MSAT_Watched )
			Frame(C, X, Y, W, RH, RGBA(255, 255, 255, 60));
		else
			Frame(C, X, Y, W, RH, RGBA(255, 255, 255, 18));
		// значок перка
		S = int(RH * 0.7);
		Pk = PerkOf(P, Lv);
		M = PerkIcon(Pk, Lv);
		if ( M != None )
		{
			C.DrawColor = RGBA(255, 255, 255, 255);
			C.SetPos(X + RH * 0.2, Y + (RH - S) / 2);
			C.DrawTile(M, S, S, 0, 0, M.MaterialUSize(), M.MaterialVSize());
		}
		TX = X + RH * 0.2 + S + RH * 0.25;
		BX = X + W - RH * 0.2 - (TS + 4) * 3;
		Nm = V.li_Players.Elements[i].Item;
		if ( P != None )
			Nm = P.PlayerName;
		C.Font = F(C, "UT2MenuFont");
		C.StrLen("Ag", XL, YL);
		if ( YL + YS > RH * 0.92 )
		{
			C.Font = F(C, "UT2SmallFont");
			YL = YS;
		}
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(242, 243, 246, 255));
		C.SetPos(TX, Y + (RH - YL - YS) / 2);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, class'MHMainLook'.static.NoColor(Nm), BX - TX - RH * 1.2));
		C.Font = F(C, "UT2SmallFont");
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
		C.SetPos(TX, Y + (RH - YL - YS) / 2 + YL);
		if ( Pk != "" )
			C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, Pk $ "  " $ Lv, BX - TX - RH * 1.2));
		// пинг: 3 палочки (<100 зелёный, <200 оранжевый, иначе красный)
		if ( P != None )
		{
			Ping = P.Ping * 4;
			Bars = 1;
			PC = RGBA(226, 74, 66, 255);
			if ( Ping < 100 )
			{
				Bars = 3;
				PC = RGBA(79, 209, 107, 255);
			}
			else if ( Ping < 200 )
			{
				Bars = 2;
				PC = RGBA(240, 160, 60, 255);
			}
			for ( k = 0; k < 3; k++ )
			{
				Col = RGBA(255, 255, 255, 40);
				if ( k < Bars )
					Col = PC;
				Rect(C, BX - RH * 0.75 + k * 5, Y + RH / 2 + 6 - (k + 1) * 4, 3, (k + 1) * 4, Col);
			}
		}
		// переключатели: текст, выкрики, голос
		j = V.FindChatListIndex(int(ID));
		for ( k = 1; k <= 3; k++ )
		{
			bOff = false;
			if ( j >= 0 && j < V.ChatList.Length )
			{
				if ( k == 1 )
					bOff = V.ChatList[j].bNoText;
				else if ( k == 2 )
					bOff = V.ChatList[j].bNoSpeech;
				else
					bOff = V.ChatList[j].bNoVoice;
			}
			DrawTog(C, BX + (TS + 4) * (k - 1), Y + (RH - TS) / 2, TS, k, bOff, bMine);
		}
	}
	if ( VoiceN == 0 )
	{
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
		C.SetPos(X + 2, VoiceY + VoiceCap);
		C.DrawTextClipped(NoPlayersText);
	}
	DrawSpecs(C, V);
}

// Переключатель: квадрат с рамкой; запрещено — красный; свой — бледный.
function DrawTog(Canvas C, float X, float Y, float S, int K, bool bOff, bool bMine)
{
	local Color Col;
	local float XL, YL;
	local string T;

	if ( bOff )
	{
		Rect(C, X, Y, S, S, RGBA(226, 74, 66, 26));
		Frame(C, X, Y, S, S, RGBA(226, 74, 66, 115));
		Col = RGBA(240, 90, 80, 255);
	}
	else
	{
		Frame(C, X, Y, S, S, RGBA(255, 255, 255, 34));
		Col = class'MHMainLook'.static.Tint(RGBA(160, 162, 168, 255));
	}
	if ( bMine )
		Col.A = 70;
	C.DrawColor = Col;
	if ( K == 3 )
	{
		C.SetPos(X + S * 0.2, Y + S * 0.2);
		C.DrawTile(Texture'STIcoAudio', S * 0.6, S * 0.6, 0, 0, 128, 128);
		return;
	}
	T = "!";
	if ( K == 1 )
		T = "T";
	C.Font = F(C, "UT2SmallFont");
	C.StrLen(T, XL, YL);
	C.SetPos(X + (S - XL) / 2, Y + (S - YL) / 2);
	C.DrawTextClipped(T);
}

// Зрители — справа под параметрами: подпись как у секции и ники столбиком.
function DrawSpecs(Canvas C, UT2K4Tab_MidGameVoiceChat V)
{
	local float X, Y, W, H, XL, YS, P;
	local int i, Row;

	X = SpecX;
	W = SpecW;
	Y = SpecY;
	H = SpecH;
	Rect(C, X, Y, W, H, RGBA(14, 14, 17, 205));
	Frame(C, X, Y, W, H, RGBA(255, 255, 255, 20));
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YS);
	P = YS * 0.6;
	Rect(C, X, Y + P * 0.6, 2, YS + P * 0.4, Accent);
	C.DrawColor = Mix(Accent, RGBA(255, 255, 255, 255), 0.35);
	C.SetPos(X + P, Y + P * 0.8);
	C.DrawTextClipped(SpecsText);
	Y += VoiceCap;
	if ( V.li_Specs == None || V.li_Specs.ItemCount == 0 )
	{
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
		C.SetPos(X + P, Y);
		C.DrawTextClipped(NoSpecsText);
		return;
	}
	for ( Row = 0; Row < SpecN; Row++ )
	{
		i = SpecTop + Row;
		if ( i >= V.li_Specs.ItemCount || i >= V.li_Specs.Elements.Length )
			break;
		Y = SpecY + VoiceCap + Row * SpecRH;
		if ( V.li_Specs.Index == i )
		{
			Rect(C, X, Y, W, SpecRH, RGBA(Accent.R, Accent.G, Accent.B, 22));
			Rect(C, X, Y, 2, SpecRH, Accent);
		}
		else if ( Row < SpecBtn.Length && SpecBtn[Row].MenuState == MSAT_Watched )
			Rect(C, X, Y, W, SpecRH, RGBA(255, 255, 255, 12));
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(200, 202, 208, 255));
		C.SetPos(X + P, Y + (SpecRH - YS) / 2);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, class'MHMainLook'.static.NoColor(V.li_Specs.Elements[i].Item), W - P * 2));
	}
}

// Голосование за карты (KFMapVotingPageX): у KF список карт — 6 строк, а пустой список голосов и чат крупные (автор 03.11:
// «окошечко косячное»). Сверху узко голоса (17%), под ними в один ряд «Режим игры» и «Поиск», список карт — больше
// половины окна, внизу чат (MapVoteFooter). Сразу после входа список карт ещё грузится («Идёт загрузка карты») — пусто.
function VoteLayout(Canvas C, MapVotingPage V)
{
	local float X, Y, W, H, P, G, RH, TH, Y1;
	local GUIComponent Srch;
	local int i;

	P = int(C.ClipY * 0.016);
	G = int(C.ClipY * 0.01);
	RH = int(C.ClipY * 0.034);
	X = V.ActualLeft() + P;
	W = V.ActualWidth() - P * 2;
	Y = V.ActualTop() + P;
	if ( WHead != None )
		Y = WHead.ActualTop() + WHead.ActualHeight() + G;
	H = V.ActualTop() + V.ActualHeight() - P - Y;
	TH = H - RH - G * 3;
	Place(V.lb_VoteCountListBox, X, Y, W, int(TH * 0.17));
	Place(V.i_MapCountListBackground, X, Y, W, int(TH * 0.17));
	Y1 = Y + int(TH * 0.17) + G;
	Place(V.co_GameType, X, Y1, int(W * 0.48), RH);
	// поиск (ed_MapSearch у KFMapVotingPageX — при сборке не виден): первый moEditBox окна
	Srch = None;
	for ( i = 0; i < V.Controls.Length && Srch == None; i++ )
		if ( moEditBox(V.Controls[i]) != None )
			Srch = V.Controls[i];
	if ( Srch != None )
		Place(Srch, X + int(W * 0.52), Y1, W - int(W * 0.52), RH);
	Y1 += RH + G;
	Place(V.lb_MapListBox, X, Y1, W, int(TH * 0.55));
	Place(V.i_MapListBackground, X, Y1, W, int(TH * 0.55));
	Y1 += int(TH * 0.55) + G;
	Place(V.f_Chat, X, Y1, W, Y + H - Y1);
}

// Вкладки окна: тёмная полоса, текст заглавными, у активной — подсветка и полоса акцента снизу.
function WTabsDraw(Canvas C)
{
	local int i;
	local GUITabButton B;
	local float X, Y, W, H, XL, YL;
	local string Cap;
	local bool bOn, bHot;

	if ( WTabs == None )
		return;
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	if ( VTabs.Length > 0 )
	{
		DrawVTabs(C);
		DrawPlayerCard(C);
		DrawOpts(C);
		if ( WTabs.ActiveTab != None && WTabs.ActiveTab.MyPanel != None
			&& InStr(Caps(string(WTabs.ActiveTab.MyPanel.Class.Name)), "STATS") >= 0 )
			DrawStats(C, WTabs.ActiveTab.MyPanel);
		if ( ++DiagN == 60 )
		{
			DiagDump(WPage, 0);
			for ( DiagN = 0; DiagN < FPx.Length; DiagN++ )
				Log("ModernHUD: esc px" @ FPx[DiagN].bVisible @ FPx[DiagN].WinLeft @ FPx[DiagN].WinTop @ FPx[DiagN].WinWidth @ FPxO[DiagN]);
			DiagN = 61;
		}
		return;
	}
	for ( i = 0; i < WTabs.TabStack.Length; i++ )
	{
		B = WTabs.TabStack[i];
		if ( B == None || !B.bVisible )
			continue;
		X = B.ActualLeft();
		Y = B.ActualTop();
		W = B.ActualWidth();
		H = B.ActualHeight();
		bOn = B == WTabs.ActiveTab;
		bHot = B.MenuState == MSAT_Watched || B.MenuState == MSAT_Pressed;
		Rect(C, X + 1, Y, W - 2, H, RGBA(12, 12, 14, 235));
		if ( bOn )
			Rect(C, X + 1, Y, W - 2, H, RGBA(Accent.R, Accent.G, Accent.B, 28));
		else if ( bHot )
			Rect(C, X + 1, Y, W - 2, H, RGBA(255, 255, 255, 12));
		Cap = class'MHMainLook'.static.Upper(B.Caption);
		C.Font = F(C, "UT2SmallFont");
		C.StrLen(Cap, XL, YL);
		if ( bOn || bHot )
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(242, 243, 246, 255));
		else
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(150, 152, 158, 255));
		C.SetPos(X + (W - XL) / 2, Y + (H - YL) / 2);
		C.DrawTextClipped(Cap);
		if ( bOn )
			Rect(C, X + H * 0.2, Y + H - 2, W - H * 0.4, 2, Accent);
	}
}

defaultproperties
{
	ColW=0.16
	PrestKey="ПРЕСТИЖ"
	DmgText="Урон всего"
	MlnText="млн"
	IfOnText="Если включено,"
	StatDef(0)="Убито зедов"
	StatDef(1)="Убийств в голову"
	StatDef(2)="Урон в ближнем бою"
	StatDef(3)="Урон дробовиками"
	StatDef(4)="Очки сварки"
	StatDef(5)="Урон автоматами"
	StatDef(6)="Убито сталкеров"
	StatDef(7)="Урон огнем"
	StatDef(8)="Урон взрывами"
	StatDef(9)="Урон пистолетами-пулеметами"
	StatDef(10)="Урон пулеметами"
	StatDef(11)="Заварено брони"
	StatDef(12)="Вылечено здоровья"
	StatDef(13)="Урон пистолетами"
	StatDef(14)="Урон турелями"
	StatDef(15)="Урон механика"
	StatDef(16)="Урон с глушителем"
	StatDef(17)="Урон ядом"
	StatDef(18)="Урон заморозкой"
	StatDef(19)="Урон электричеством"
	StatDef(20)="Самолечение"
	StatDef(21)="Передано денег"
	StatDef(22)="Время зед-тайма"
	StatDef(23)="Время в игре"
	StatDef(24)="Волн в одиночку"
	StatDef(25)="Убито Патриархов"
	StatDef(26)="Побед"
	StatDef(27)="Поражений"
	StatDmg(0)=2
	StatDmg(1)=3
	StatDmg(2)=5
	StatDmg(3)=7
	StatDmg(4)=8
	StatDmg(5)=9
	StatDmg(6)=10
	StatDmg(7)=13
	StatDmg(8)=14
	StatDmg(9)=15
	StatDmg(10)=16
	StatDmg(11)=17
	StatDmg(12)=18
	StatDmg(13)=19
	PerkKey(0)="БЕРСЕРК"
	PerkBase(0)="Berserker"
	PerkKey(1)="BERSERK"
	PerkBase(1)="Berserker"
	PerkKey(2)="ПОДДЕРЖ"
	PerkBase(2)="Support"
	PerkKey(3)="SUPPORT"
	PerkBase(3)="Support"
	PerkKey(4)="СНАЙПЕР"
	PerkBase(4)="Sharpshooter"
	PerkKey(5)="SHARP"
	PerkBase(5)="Sharpshooter"
	PerkKey(6)="КОММАНДО"
	PerkBase(6)="Commando"
	PerkKey(7)="COMMANDO"
	PerkBase(7)="Commando"
	PerkKey(8)="ПОДРЫВ"
	PerkBase(8)="Demolition"
	PerkKey(9)="DEMOLI"
	PerkBase(9)="Demolition"
	PerkKey(10)="БИОХИМ"
	PerkBase(10)="Chemist"
	PerkKey(11)="CHEMIST"
	PerkBase(11)="Chemist"
	PerkKey(12)="FIREBUG"
	PerkBase(12)="Chemist"
	PerkKey(13)="МЕДИК"
	PerkBase(13)="Medic"
	PerkKey(14)="MEDIC"
	PerkBase(14)="Medic"
	PerkKey(15)="ДЖАГГЕР"
	PerkBase(15)="Juggernaut"
	PerkKey(16)="JUGGER"
	PerkBase(16)="Juggernaut"
	PerkKey(17)="ДИВЕРС"
	PerkBase(17)="Saboteur"
	PerkKey(18)="SABOT"
	PerkBase(18)="Saboteur"
	PerkKey(19)="ГАНФАЙТ"
	PerkBase(19)="GunFighter"
	PerkKey(20)="GUNFIGHT"
	PerkBase(20)="GunFighter"
	PerkKey(21)="МЕХАНИК"
	PerkBase(21)="Engineer"
	PerkKey(22)="TECHNIC"
	PerkBase(22)="Engineer"
	PerkKey(23)="ENGINEER"
	PerkBase(23)="Engineer"
	PerkKey(24)="ИНФИЛЬТР"
	PerkBase(24)="Infiltrator"
	PerkKey(25)="INFILTR"
	PerkBase(25)="Infiltrator"
	PerkKey(26)="PHANTOM"
	PerkBase(26)="Infiltrator"
	TierName(0)="Green"
	TierName(1)="Orange"
	TierName(2)="Blue"
	TierName(3)="Purple"
	TierName(4)="Red"
	TierName(5)="Silver"
	TierName(6)="Dark"
	TierName(7)="Gold"
	PriKey(0)="ВЫБОР НАВЫКА"
	PriKey(1)="ВЫБРАТЬ"
	PriKey(2)="SELECT PERK"
	PriKey(3)="СОХРАНИТЬ"
	FootKey(0)="КАРТ"
	FootKey(1)="MAP"
	FootKey(2)="ИСКЛЮЧ"
	FootKey(3)="КИК"
	FootKey(4)="KICK"
	FootKey(5)="В ИЗБРАН"
	FootKey(6)="ADD TO"
	FootKey(7)="FAVOR"
	FootKey(8)="СЕРВЕР"
	FootKey(9)="SERVER"
	FootKey(10)="НАСТРО"
	FootKey(11)="ПАРАМЕТ"
	FootKey(12)="SETTING"
	FootKey(13)="НАБЛЮД"
	FootKey(14)="SPECTAT"
	FootKey(15)="ИГРАТЬ"
	FootKey(16)="JOIN"
	FootKey(17)="PLAY"
	FootKey(18)="СДАТЬ"
	FootKey(19)="FORFEIT"
	FootKey(20)="ОТКЛЮЧ"
	FootKey(21)="DISCONNECT"
	FootKey(22)="ВЫХОД"
	FootKey(23)="EXIT"
	FootKey(24)="QUIT"
	FootSide(13)=1
	FootSide(14)=1
	FootSide(15)=1
	FootSide(16)=1
	FootSide(17)=1
	FootSide(18)=1
	FootSide(19)=1
	FootSide(20)=1
	FootSide(21)=1
	FootSide(22)=1
	FootSide(23)=1
	FootSide(24)=1
	FootTone(18)=2
	FootTone(19)=2
	FootTone(20)=2
	FootTone(21)=2
	FootTone(22)=2
	FootTone(23)=2
	FootTone(24)=2
	HoursText="ч"
	MinText="мин"
	ProfileText="Профиль"
	TrFrom(0)="GameType"
	TrTo(0)="Режим"
	TrFrom(1)="MapName"
	TrTo(1)="Карта"
	TrFrom(2)="Map Name"
	TrTo(2)="Карта"
	TrFrom(3)="Votes"
	TrTo(3)="Голоса"
	TrFrom(4)="Rating"
	TrTo(4)="Рейтинг"
	TrFrom(5)="Played"
	TrTo(5)="Сыграно"
	TrFrom(6)="Seq"
	TrTo(6)="Seq"
	TrFrom(7)="Select Game Type:"
	TrTo(7)="Режим игры:"
	TrFrom(8)="Search:"
	TrTo(8)="Поиск:"
	TrFrom(9)="Game Type"
	TrTo(9)="Режим"
	TrFrom(10)="Player"
	TrTo(10)="Игрок"
	TrFrom(11)="Map"
	TrTo(11)="Карта"
	TrFrom(12)="Vote"
	TrTo(12)="Голосовать"
	TrFrom(13)="Submit"
	TrTo(13)="Отправить"
	TrFrom(14)="Close"
	TrTo(14)="Закрыть"
	TrFrom(15)="Map Voting"
	TrTo(15)="Голосование за карту"
	TrFrom(16)="Kick Voting"
	RaceProp(0)="AllText"
	RaceProp(1)="StockText"
	RaceProp(2)="CustomText"
	RaceRu(0)="Все"
	RaceRu(1)="Стандартные"
	RaceRu(2)="Свои"
	SiteText="Сайт"
	DonateText="Донат"
	VoiceHead="ИГРОКИ  ·  ТЕКСТ / ВЫКРИКИ / ГОЛОС"
	NoPlayersText="Нет игроков"
	SpecsText="ЗРИТЕЛИ"
	NoSpecsText="Нет зрителей"
	TrFrom(17)="Did you like this map?"
	TrTo(17)="Понравилась карта?"
	TrFrom(18)="Like"
	TrTo(18)="Нравится"
	TrFrom(19)="Dislike"
	TrTo(19)="Не нравится"
	TrFrom(20)="Show"
	TrTo(20)="Показать"
	TrTo(16)="Голосование за исключение"
	BtnCap(0)="Настройки"
	BtnIco(0)=Texture'MMIcoSettings'
	BtnCap(1)="Сервера"
	BtnIco(1)=Texture'MMIcoNet'
	BtnCap(2)="Отключиться"
	BtnIco(2)=Texture'BRIcoBack'
	BtnCap(3)="Выход"
	BtnIco(3)=Texture'MMIcoQuit'
	BtnCap(4)="В избранное"
	BtnIco(4)=Texture'BRIcoStar'
	BtnCap(5)="Карты"
	BtnIco(5)=Texture'BRIcoLan'
	BtnCap(6)="Исключение"
	BtnIco(6)=Texture'BRIcoUsers'
	BtnCap(7)="Наблюдать"
	BtnIco(7)=Texture'BRIcoEye'
	BtnCap(8)="Играть"
	BtnIco(8)=Texture'MMIcoPlay'
	BtnCap(9)="Discord"
	BtnIco(9)=Texture'BRIcoUsers'
	BtnCap(10)="Форум"
	BtnIco(10)=Texture'BRIcoNews'
	BtnCap(11)="Сохранить"
	BtnIco(11)=Texture'BRIcoRefresh'
}
