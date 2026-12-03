// Окна KF с вкладками (UT2K4MainPage): «Параметры» (KFSettingsPage), «Сетевая игра» (KFServerBrowser), «Создать игру»,
// «Одиночная» — в виде демки (HUD\mockup\menu_demo.html#set, #net). Окно и все его пункты остаются ванильными
// (настройки, список серверов, кнопки работают как в KF) — меняется только отрисовка:
//  - заголовок: иконка, «ПАРАМЕТРЫ», подзаголовок с названием вкладки, линия акцента;
//  - вкладки: заглавными, с иконками, у активной — полоса акцента снизу (рисуются из c_Tabs.OnDraw, кнопки — пусто);
//  - секции (GUISectionBackground): тёмная панель с тонкой рамкой, подпись заглавными цветом акцента;
//  - флажки (GUICheckBoxButton): переключатели, включённый — цвета акцента;
//  - заголовки колонок таблиц (GUIMultiColumnListHeader): заглавными, приглушённо, тонкие разделители.
// Цвет акцента читается каждый кадр. Подключает MHKeeper (Apply на каждую новую страницу KFSettingsPage).
// Строки с кириллицей — только в defaultproperties.
class MHSettingsLook extends GUIComponent;

#exec TEXTURE IMPORT NAME=STIcoGame FILE=Textures\STIcoGame.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=STIcoVideo FILE=Textures\STIcoVideo.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=STIcoAudio FILE=Textures\STIcoAudio.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=STIcoKeys FILE=Textures\STIcoKeys.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=STIcoMouse FILE=Textures\STIcoMouse.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=STIcoHud FILE=Textures\STIcoHud.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoNews FILE=Textures\BRIcoNews.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoStar FILE=Textures\BRIcoStar.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoUsers FILE=Textures\BRIcoUsers.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoLan FILE=Textures\BRIcoLan.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoNet FILE=Textures\BRIcoNet.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoEye FILE=Textures\BRIcoEye.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoBack FILE=Textures\BRIcoBack.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoRefresh FILE=Textures\BRIcoRefresh.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHBrowserBg FILE=Textures\MHBrowserBg.tga MIPS=OFF LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHMenuBg FILE=Textures\MHMenuBg.tga MIPS=OFF LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=BRIcoFilter FILE=Textures\BRIcoFilter.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface

var UT2K4MainPage Page;
var Engine GraphicsEngine; // global engine, never cache a replaceable RenderDevice
var array<MHSkin> Skins;
var array<GUIComponent> Skinned;     // кому уже назначен MHSkin (новые элементы — раз в секунду из сторожа)
var Material TabIco[6];
var Material Icon;          // иконка в заголовке окна
var bool bSeeThru;          // Escape и профиль: «стекло» — фон окна и секций полупрозрачный (MHWinLook.WFrame)
var int GlassDim, GlassWin, GlassSec;   // затемнение экрана, окно, секции (0–255)
var bool bSetDone;          // MHSetLook.Setup уже вызван
var string NewsText;        // текст вкладки «Новости»
var string Title, Subtitle, TitleSettings, TitleBrowser, TitleHost, TitleSolo;
var Color Accent;
var GUIButton CloseBtn;           // крестик в заголовке «Параметров»
var string HotHint;          // подсказка пункта под мышью (ставит MHSetSkin.DrawPanelRow, рисует подвал)
var string HintIdle;         // подвал без пункта под мышью
var float WinL, WinT, WinW, WinH, HdH, FtH;   // окно, высота заголовка и подвала (доли экрана)
var bool bLoggedBtn, bLoggedFoot, bLoggedBg, bDiagHud;
// Кнопки подвала — свои «двойники» на странице (рисуются последними, поверх панелей): кнопки KF в подвале окна
// не было видно или их сдвигал KF. Клик двойника вызывает обработчик оригинала, оригинал спрятан за экран.
var array<GUIButton> PxB, PxO;
var array<int> PxAct, PxSide;   // действие: 0 — клик оригинала, 1 — фильтры, 2 — наблюдать; сторона: 0 — слева, 1 — справа
var float PxL, PxR;             // свободное место в подвале между кнопками (пиксели)
var bool bFilters;              // панель фильтров «Интернета» открыта
var string FilterCap, SpectateCap, WaveText, PingText, BackCap, TitleProfile, SubProfile, ParamsText;
var array<float> SrvCol;   // доли колонок списка серверов: инфо, имя, карта, игроки, волна, пинг
var bool bLoggedDet;
var bool bKFLayout;       // раскладка браузера как в KF (свою не ставить)
var float LeftK;                // доля ширины слева в браузере (список серверов и игроки), справа — карта и параметры
var array<GUISplitter> DetS;    // правая колонка браузера (игроки, параметры) сдвинута вниз под карточку сервера
var array<float> DetT, DetX, DetY, DetW, DetH;   // её WinTop после сдвига и прямоугольник карточки (пиксели)
var GUIEditBox Search;          // поиск в браузере (имя сервера или карта)
var UT2K4Browser_ServersList FiltList;   // список, к которому применён фильтр поиска
var array<int> FiltHidden;      // скрытые фильтром строки (индексы Servers)
var string FiltText, SearchHint, PlayersText, NoSelText;
var int FiltLen;                // сколько серверов уже проверено фильтром
var float BtnGap;            // промежуток между кнопками (доля ширины экрана; лобби — чтобы не слипались)
var GUIComponent ShiftComp;   // секция, сдвинутая ради содержимого (лобби: «Текущий навык»): рамку рисуем на старом месте
var float ShiftX, ShiftY;     // сдвиг ShiftComp (доли экрана: влево, вниз)
var bool bWindow;             // окно по центру (Параметры, Сетевая игра), а не на весь экран   // окно «Параметров» (доли экрана), как в демке #set

static function Apply(UT2K4MainPage M)
{
	local int i;
	local MHSettingsLook L;

	if ( M == None )
		return;
	for ( i = 0; i < M.Controls.Length; i++ )
		if ( MHSettingsLook(M.Controls[i]) != None )
		{
			MHSettingsLook(M.Controls[i]).Scan();
			return;
		}
	L = MHSettingsLook(M.AddComponent("ModernHUD.MHSettingsLook"));
	if ( L != None )
	{
		L.Setup(M);
		Log("ModernHUD: settings restyled, skins " $ L.Skins.Length);
	}
}

function Setup(UT2K4MainPage M)
{
	Page = M;
	if ( UT2K4ServerBrowser(M) != None )
	{
		Title = TitleBrowser;
		Icon = Texture'MMIcoNet';
		TabIco[0] = Texture'BRIcoNews';
		TabIco[1] = Texture'BRIcoStar';
		TabIco[2] = Texture'BRIcoUsers';
		TabIco[3] = Texture'BRIcoLan';
		TabIco[4] = Texture'BRIcoNet';
	}
	else if ( UT2K4SettingsPage(M) != None )
	{
		Title = TitleSettings;
		Icon = Texture'MMIcoSettings';
		TabIco[0] = Texture'STIcoGame';
		TabIco[1] = Texture'STIcoVideo';
		TabIco[2] = Texture'STIcoAudio';
		TabIco[3] = Texture'STIcoKeys';
		TabIco[4] = Texture'STIcoMouse';
		TabIco[5] = Texture'STIcoHud';
	}
	else if ( KFProfileAndAchievements(M) != None )
	{
		Title = TitleProfile;
		Icon = Texture'MMIcoProfile';
		TabIco[0] = Texture'MMIcoProfile';
		TabIco[1] = Texture'BRIcoStar';
	}
	else if ( KFGamePageMP(M) != None )
	{
		Title = TitleHost;
		Icon = Texture'MMIcoHost';
	}
	else if ( KFGamePageSP(M) != None )
	{
		Title = TitleSolo;
		Icon = Texture'MMIcoPlay';
	}
	else
	{
		Title = class'MHMainLook'.static.Upper(M.t_Header.Caption);
		Icon = Texture'MMIcoHex';
	}
	if ( M.c_Tabs != None )
	{
		M.c_Tabs.OnDraw = BackDraw;        // подложка — до панелей
		M.c_Tabs.OnRendered = TabsDraw;    // вкладки — после: в браузере панель списка залезает на ряд вкладок
	}
	if ( UT2K4ServerBrowser(M) != None )
		SelFont();
	if ( M.t_Header != None )
		AddSkin(M.t_Header, 3);
	if ( UT2K4SettingsPage(M) != None || UT2K4ServerBrowser(M) != None || KFProfileAndAchievements(M) != None )
		SettingsWindow(M);
	Scan();
}

// «Параметры» — окном по центру, как в демке (#set): было на весь экран, заголовок узкой полоской сверху.
// Заголовок, вкладки и подвал ставим в рамку окна; под окном — затемнённый фон, само окно — тёмная панель.
// Кнопки подвала KF раскладывает сам внутри подвала; рисуем их своими (иконка, «Назад» залита акцентом).
function SettingsWindow(UT2K4MainPage M)
{
	local int i;

	if ( M.t_Header != None )
		Log("ModernHUD: settings header " $ M.t_Header.WinLeft @ M.t_Header.WinTop @ M.t_Header.WinWidth @ M.t_Header.WinHeight);
	if ( M.c_Tabs != None )
		Log("ModernHUD: settings tabs " $ M.c_Tabs.WinLeft @ M.c_Tabs.WinTop @ M.c_Tabs.WinWidth @ M.c_Tabs.WinHeight @ M.c_Tabs.TabHeight);
	if ( M.t_Footer != None )
		Log("ModernHUD: settings footer " $ M.t_Footer.WinLeft @ M.t_Footer.WinTop @ M.t_Footer.WinWidth @ M.t_Footer.WinHeight);
	SetWin(M.t_Header, WinL, WinT, WinW, HdH);
	SetWin(M.c_Tabs, WinL, WinT + HdH, WinW, WinH - HdH - FtH);
	SetWin(M.t_Footer, WinL, WinT + WinH - FtH, WinW, FtH);
	FitPanels();
	for ( i = 0; i < M.Controls.Length; i++ )
		if ( M.Controls[i] != None )
			Log("ModernHUD: settings ctl " $ M.Controls[i].Class.Name @ M.Controls[i].Name @ M.Controls[i].WinLeft @ M.Controls[i].WinTop
				@ M.Controls[i].WinWidth @ M.Controls[i].WinHeight @ int(M.Controls[i].bBoundToParent) @ int(M.Controls[i].bVisible));
	if ( M.i_Background != None )
		M.i_Background.OnRendered = WinBack;
	// картинки поверх фона (KF) закрывали наш фон за окном
	if ( M.i_bkChar != None )
		M.i_bkChar.OnDraw = SkipDraw;
	if ( M.i_bkScan != None )
		M.i_bkScan.OnDraw = SkipDraw;
	bWindow = true;
	if ( UT2K4SettingsPage(M) != None )
	{
		M.OnPreDraw = SetPreDraw;
		M.OnKeyEvent = SetKey;
	}
	if ( M.t_Footer != None )
	{
		M.t_Footer.Style = None;   // кнопки подвала — двойники на странице (AddPx)
		M.t_Footer.OnRendered = FootDraw;
	}
	// кнопки подвала «Параметров»: b_Back (залита акцентом, стрелка) и b_Defaults; ставит их SetPreDraw.
	// В «Сетевой игре» кнопки раскладывает сам подвал (ButtonFooter) от своего края — едут вместе с ним.
	if ( UT2K4Settings_Footer(M.t_Footer) != None )
	{
		// Act 4/5: vanilla footer uses InternalOnClick(Sender==b_Back/b_Defaults)->SettingsPage.Back/DefaultsButtonClicked();
		// forwarding b_Back.OnClick is unreliable, so call the page methods directly.
		AddPx(UT2K4Settings_Footer(M.t_Footer).b_Back, Texture'BRIcoBack', true, 1, 4);
		AddPx(UT2K4Settings_Footer(M.t_Footer).b_Defaults, Texture'BRIcoRefresh', false, 1, 5);
	}
	// браузер как в демке: слева Назад, Фильтры, Обновить; справа Играть (акцент), Наблюдать
	if ( UT2K4ServerBrowser(M) != None && UT2K4ServerBrowser(M).f_Browser != None )
	{
		AddPx(UT2K4ServerBrowser(M).f_Browser.b_Back, Texture'BRIcoBack', false, 0, 0);
		AddPx(None, Texture'BRIcoFilter', false, 0, 1, FilterCap);
		AddPx(UT2K4ServerBrowser(M).f_Browser.b_Refresh, Texture'BRIcoRefresh', false, 0, 0);
		AddPx(UT2K4ServerBrowser(M).f_Browser.b_Join, Texture'MMIcoPlay', true, 1, 0);
		AddPx(None, Texture'BRIcoEye', false, 1, 2, SpectateCap);
		HideOrig(UT2K4ServerBrowser(M).f_Browser.b_Spectate);
		HideOrig(UT2K4ServerBrowser(M).f_Browser.b_Filter);
	}
	// профиль: Назад (закрыть) слева, Сохранить (акцент) справа
	if ( KFProfileAndAchievements_Footer(M.t_Footer) != None )
	{
		M.OnRendered = ProfName;   // ник Steam: KF рисовал его по старому месту вкладок — посреди окна
		AddPx(None, Texture'BRIcoBack', false, 0, 3, BackCap);
		AddPx(KFProfileAndAchievements_Footer(M.t_Footer).b_Save, Texture'BRIcoRefresh', true, 1, 0);
	}
	if ( UT2K4ServerBrowser(M) != None )
	{
		Search = GUIEditBox(M.AddComponent("XInterface.GUIEditBox"));
		if ( Search != None )
		{
			Search.StyleName = "NoBackground";
			Search.Style = Controller.GetStyle("NoBackground", Search.FontScale);
			Search.OnDraw = SearchDraw;
			Search.TextStr = "";
		}
	}
	CloseBtn = GUIButton(M.AddComponent("XInterface.GUIButton"));
	if ( CloseBtn != None )
	{
		CloseBtn.Caption = "";
		CloseBtn.OnClick = CloseClick;
		CloseBtn.OnDraw = CloseDraw;
		CloseBtn.bNeverFocus = true;
		CloseBtn.bTabStop = false;
	}
}

// Панели вкладок KF ставит от страницы (на весь экран) — подгоняем под окно: под рядом вкладок до подвала.
function FitPanels()
{
	local int i;
	local float Top;

	if ( Page == None || Page.c_Tabs == None )
		return;
	Top = WinT + HdH + Page.c_Tabs.TabHeight + 0.006;
	for ( i = 0; i < Page.c_Tabs.TabStack.Length; i++ )
		if ( Page.c_Tabs.TabStack[i] != None && Page.c_Tabs.TabStack[i].MyPanel != None )
			SetWin(Page.c_Tabs.TabStack[i].MyPanel, WinL, Top, WinW, WinT + WinH - FtH - Top);
}

// Поле поиска: тёмная плашка с рамкой (под мышью/в фокусе — акцент), пустое — подсказка; текст рисует KF.
function bool SearchDraw(Canvas C)
{
	local float X, Y, W, H, XL, YL;

	X = Search.ActualLeft();
	Y = Search.ActualTop();
	W = Search.ActualWidth();
	H = Search.ActualHeight();
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	Rect(C, X - H * 0.3, Y, W + H * 0.3, H, RGBA(22, 22, 26, 240));
	if ( Search.MenuState == MSAT_Focused || Search.MenuState == MSAT_Watched )
		Frame(C, X - H * 0.3, Y, W + H * 0.3, H, Accent);
	else
		Frame(C, X - H * 0.3, Y, W + H * 0.3, H, RGBA(255, 255, 255, 34));
	if ( Search.TextStr == "" && Search.MenuState != MSAT_Focused )
	{
		C.Font = F(C, "UT2SmallFont");
		C.StrLen("Ag", XL, YL);
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(110, 112, 118, 255));
		C.SetPos(X, Y + (H - YL) / 2);
		C.DrawTextClipped(SearchHint);
	}
	return false;
}

// Список активной вкладки браузера (или None).
function UT2K4Browser_ServersList ActiveList()
{
	if ( Page == None || Page.c_Tabs == None || Page.c_Tabs.ActiveTab == None )
		return None;
	if ( UT2K4Browser_ServerListPageBase(Page.c_Tabs.ActiveTab.MyPanel) == None )
		return None;
	return UT2K4Browser_ServerListPageBase(Page.c_Tabs.ActiveTab.MyPanel).li_Server;
}

// Фильтр поиска: строки, где нет текста ни в имени, ни в карте, убираем из списка (RemovedItem — сами данные
// Servers остаются), при смене текста/вкладки возвращаем (AddedItem). После «Обновить» KF чистит список —
// тогда скрытые просто забываем. Новые ответы серверов проверяем по мере прихода.
function Filter()
{
	local UT2K4Browser_ServersList Li;
	local string Want, Hay;
	local int k;

	if ( Search == None )
		return;
	Li = ActiveList();
	Want = class'MHMainLook'.static.Upper(Search.TextStr);
	if ( FiltList != None && FiltList.Servers.Length < FiltLen )
	{
		FiltHidden.Length = 0;
		FiltLen = 0;
	}
	if ( Li != FiltList || Want != FiltText )
	{
		if ( FiltList != None )
			for ( k = 0; k < FiltHidden.Length; k++ )
				if ( FiltHidden[k] < FiltList.Servers.Length )
					FiltList.AddedItem(FiltHidden[k]);
		if ( FiltList != None && FiltHidden.Length > 0 )
			FiltList.NeedsSorting = true;
		FiltHidden.Length = 0;
		FiltLen = 0;
		FiltList = Li;
		FiltText = Want;
	}
	if ( Li == None )
		return;
	if ( Want == "" )
	{
		FiltLen = Li.Servers.Length;
		return;
	}
	for ( k = FiltLen; k < Li.Servers.Length; k++ )
	{
		Hay = class'MHMainLook'.static.Upper(class'MHMainLook'.static.NoColor(Li.Servers[k].ServerName) $ " " $ Li.Servers[k].MapName);
		if ( InStr(Hay, Want) < 0 )
		{
			Li.RemovedItem(k);
			FiltHidden[FiltHidden.Length] = k;
		}
	}
	FiltLen = Li.Servers.Length;
}

// Карточка выбранного сервера в подвале браузера (вместо подсказки): имя, карта, игроки, волна, пинг.
function DrawSelServer(Canvas C, float X, float Y, float W, float H)
{
	local UT2K4Browser_ServersList Li;
	local int k;
	local float XL, YL, TX;
	local string S;

	Li = ActiveList();
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YL);
	TX = X + H * 0.35;
	if ( Li == None || Li.Index < 0 || Li.Index >= Li.SortData.Length )
	{
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(120, 122, 128, 255));
		C.SetPos(TX, Y + (H - YL) / 2);
		if ( Li != None )
			C.DrawTextClipped(NoSelText);
		return;
	}
	k = Li.SortData[Li.Index].SortItem;
	if ( k < 0 || k >= Li.Servers.Length )
		return;
	Accent = class'MHMainLook'.static.AccentColor();
	Rect(C, X + H * 0.15, Y + H * 0.18, 3, H * 0.64, Accent);
	S = class'MHSetSkin'.static.FitS(C, class'MHMainLook'.static.NoColor(Li.Servers[k].ServerName), W * 0.5);
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(240, 241, 244, 255));
	C.SetPos(TX, Y + H / 2 - YL);
	C.DrawTextClipped(S);
	S = Li.Servers[k].MapName $ "   " $ PlayersText @ Li.Servers[k].CurrentPlayers $ "/" $ (Li.Servers[k].MaxPlayers & 255);
	if ( Li.Servers[k].FinalWave > 0 )
		S = S $ "   " $ Li.Servers[k].CurrentWave $ "/" $ Li.Servers[k].FinalWave;
	if ( Li.Servers[k].Ping < 9999 )
		S = S $ "   " $ Li.Servers[k].Ping $ " ms";
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(TX, Y + H / 2);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, S, W * 0.5));
}

function SetWin(GUIComponent C, float X, float Y, float W, float H)
{
	if ( C == None )
		return;
	C.bBoundToParent = false;
	C.bScaleToParent = false;
	C.WinLeft = X;
	C.WinTop = Y;
	C.WinWidth = W;
	C.WinHeight = H;
}

// Кнопки подвала KF каждый кадр ставит у правого края экрана в пикселях (UT2K4SettingsPage.InternalOnPreDraw) —
// в нашем окне их не было видно. Сначала раскладка KF (ширина по тексту), затем переносим их в подвал окна.
function bool SetPreDraw(Canvas C)
{
	UT2K4SettingsPage(Page).InternalOnPreDraw(C);
	return false;
}

// Кнопка подвала в пикселях: ширина по тексту, прижата правым краем к R; возвращает левый край для следующей.
function float PlaceBtn(Canvas C, GUIButton B, float R, float Y, float H)
{
	local float XL, YL;

	if ( B == None || !B.bVisible )
		return R;
	C.Font = F(C, "UT2SmallFont");
	C.StrLen(class'MHMainLook'.static.Upper(B.Caption), XL, YL);
	B.bBoundToParent = false;
	B.bScaleToParent = false;
	B.WinWidth = int(XL + H * 0.45 + H * 1.6);
	B.WinHeight = H;
	B.WinLeft = R - B.WinWidth;
	B.WinTop = Y;
	if ( !bLoggedBtn )
	{
		bLoggedBtn = true;
		Log("ModernHUD: settings foot button" @ B.WinLeft @ B.WinTop @ B.WinWidth @ B.WinHeight);
	}
	return B.WinLeft - int(H * 0.25);
}

function bool CloseClick(GUIComponent Sender)
{
	Log("ModernHUD: settings CloseClick -> BackButtonClicked page=" $ UT2K4SettingsPage(Page));
	SaveAllSettingsTabs();
	if ( UT2K4SettingsPage(Page) != None )
		UT2K4SettingsPage(Page).BackButtonClicked();
	else
		Controller.CloseMenu(false);
	return true;
}

// Крестик: тонкий × , под мышью — цвет акцента.
function bool CloseDraw(Canvas C)
{
	local float X, Y, S;
	local int N, k;
	local Color Col;

	if ( CloseBtn == None )
		return true;
	X = CloseBtn.ActualLeft();
	Y = CloseBtn.ActualTop();
	S = CloseBtn.ActualWidth();
	C.Style = 5;
	if ( CloseBtn.MenuState == MSAT_Watched || CloseBtn.MenuState == MSAT_Pressed )
	{
		Rect(C, X, Y, S, S, RGBA(Accent.R, Accent.G, Accent.B, 40));
		C.DrawColor = Accent;
	}
	else
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(170, 172, 178, 255));
	// тонкий крест из точек по диагоналям (буква «x» выглядела не так, как в демке)
	N = int(S * 0.42);
	X += int((S - N) / 2);
	Y += int((S - N) / 2);
	Col = C.DrawColor;
	for ( k = 0; k < N; k++ )
	{
		Rect(C, X + k, Y + k, 2, 2, Col);
		Rect(C, X + N - 1 - k, Y + k, 2, 2, Col);
	}
	return true;
}

// Escape в «Параметрах» = «Назад». KF сохраняет пункты вкладок только при закрытии без отмены
// (Settings_Tabs.Closed: !bCancelled -> SaveSettings), а Escape — отмена: растительность, блики, погода, следы
// от попаданий не записывались в ini (автор: «перезайти — всё ломается»). Разрешение KF применяет сразу.
function bool SetKey(out byte Key, out byte State, float Delta)
{
	if ( Key == 0x1B && State == 1 )   // IK_Escape, IST_Press
	{
		Log("ModernHUD: settings Esc -> BackButtonClicked page=" $ UT2K4SettingsPage(Page));
		SaveAllSettingsTabs();
		if ( UT2K4SettingsPage(Page) != None )
			UT2K4SettingsPage(Page).BackButtonClicked();
		else if ( Controller != None )
			Controller.CloseMenu(false);
		return true;
	}
	return false;
}

// Под окном: фон KF затемнён, окно — тёмная панель, тонкая рамка, сверху линия акцента.
function WinBack(Canvas C)
{
	local float X, Y, W, H, S;
	local Material Bg;

	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	// фон за окном (автор: «прозрачности нет», за окном было чёрное): браузер — Test.jpg, «Параметры» в главном
	// меню — картинка главного меню; в игре (есть GRI) — без картинки
	Bg = None;
	if ( UT2K4ServerBrowser(Page) != None )
		Bg = Texture'MHBrowserBg';   // Test.jpg автора (в KillingFloor2HUD.utx его больше нет)
	else if ( PlayerOwner() != None && (PlayerOwner().Level.GetURLMap() ~= "Entry" || InStr(Caps(PlayerOwner().Level.GetURLMap()), "KFINTRO") >= 0) )
		Bg = Texture'MHMenuBg';      // коридор главного меню
	if ( !bLoggedBg )
	{
		bLoggedBg = true;
		Log("ModernHUD: window bg" @ Bg @ PlayerOwner().Level.GetURLMap());
	}
	if ( Bg != None )
	{
		C.Style = 1;   // STY_Normal: у картинки нет альфы, в STY_Alpha она прозрачная (фон был чёрным)
		C.DrawColor = RGBA(255, 255, 255, 255);
		C.SetPos(0, 0);
		C.DrawTile(Bg, C.ClipX, C.ClipY, 0, 0, Bg.MaterialUSize(), Bg.MaterialVSize());
		C.Style = 5;
	}
	// как в демке: фон просвечивает сквозь окно (у браузера — сильнее: Test.jpg тёмный)
	X = int(WinL * C.ClipX);
	Y = int(WinT * C.ClipY);
	W = int(WinW * C.ClipX);
	H = int(WinH * C.ClipY);
	if ( UT2K4ServerBrowser(Page) != None )
	{
		Rect(C, 0, 0, C.ClipX, C.ClipY, RGBA(0, 0, 0, 40));
		Rect(C, X, Y, W, H, RGBA(12, 12, 14, 150));
	}
	else
	{
		Rect(C, 0, 0, C.ClipX, C.ClipY, RGBA(0, 0, 0, 100));
		Rect(C, X, Y, W, H, RGBA(14, 14, 16, 196));
	}
	LayPx(C);
	if ( UT2K4Browser_ServerListPageBase(ActivePanel()) != None )
	{
		FilterShow(KFServerListPageInternet(ActivePanel()));
	}
	Frame(C, X - 1, Y - 1, W + 2, H + 2, RGBA(255, 255, 255, 26));
	// крестик в заголовке окна (как в демке) = «Назад»
	if ( CloseBtn != None )
	{
		S = int(HdH * C.ClipY * 0.42);
		CloseBtn.bBoundToParent = false;
		CloseBtn.bScaleToParent = false;
		CloseBtn.WinWidth = S;
		CloseBtn.WinHeight = S;
		CloseBtn.WinLeft = int(X + W - S * 1.6);
		CloseBtn.WinTop = int(Y + (HdH * C.ClipY - S) / 2);
	}
	if ( Search != None )
	{
		S = int(HdH * C.ClipY * 0.5);
		Search.bBoundToParent = false;
		Search.bScaleToParent = false;
		Search.WinWidth = int(W * 0.24);
		Search.WinHeight = S;
		Search.WinLeft = int(X + W - HdH * C.ClipY * 0.42 * 2.2 - W * 0.24);
		Search.WinTop = int(Y + (HdH * C.ClipY - S) / 2);
	}
	C.DrawColor = RGBA(Accent.R, Accent.G, Accent.B, 230);
	C.SetPos(X + W / 2, Y);
	C.DrawTile(Texture'MHGradH', W / 2, 2, 0, 0, 256, 4);
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHGradH', W / 2, 2, 256, 0, -256, 4);
}

// Подвал: линия сверху, слева — подсказка к пункту под мышью (как в демке), кнопки KF справа рисуются сами.
function FootDraw(Canvas C)
{
	local float X, Y, W, H, XL, YL;
	local string S;
	local GUIComponent Ft;

	Ft = Page.t_Footer;
	X = Ft.ActualLeft();
	Y = Ft.ActualTop();
	W = Ft.ActualWidth();
	H = Ft.ActualHeight();
	C.Style = 5;
	if ( !bLoggedFoot )
		LogFoot();
	Rect(C, X, Y, W, 1, RGBA(255, 255, 255, 22));
	if ( UT2K4ServerBrowser(Page) != None )
	{
		Filter();
		// строка состояния KF («Проверка завершена: серверов …») — между кнопками
		S = "";
		if ( UT2k4Browser_Footer(Page.t_Footer) != None && UT2k4Browser_Footer(Page.t_Footer).t_StatusBar != None )
		{
			S = UT2k4Browser_Footer(Page.t_Footer).t_StatusBar.Caption;
			UT2k4Browser_Footer(Page.t_Footer).t_StatusBar.OnDraw = SkipDraw;
		}
		if ( PxL >= PxR )
			return;
		C.Font = F(C, "UT2SmallFont");
		C.StrLen("Ag", XL, YL);
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(130, 132, 138, 255));
		C.SetPos(PxL + H * 0.2, Y + (H - YL) / 2);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, S, PxR - PxL - H * 0.4));
		return;
	}
	S = HotHint;
	if ( S == "" && UT2K4SettingsPage(Page) != None )
		S = HintIdle;
	HotHint = "";
	// подсказка — между кнопками слева и справа
	X = FMax(X + H * 0.35, PxL + H * 0.2);
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YL);
	S = class'MHSetSkin'.static.FitS(C, S, FMax(10, PxR - X - H * 0.3));
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(X, Y + (H - YL) / 2);
	C.DrawTextClipped(S);
}

// Ник Steam в профиле — справа в ряду вкладок, приглушённо.
function ProfName(Canvas C)
{
	local string N;
	local float XL, YL, Y, H;

	if ( Page == None || Page.c_Tabs == None || Page.c_Tabs.TabStack.Length == 0 || Page.c_Tabs.TabStack[0] == None )
		return;
	N = Controller.SteamGetUserName();
	Y = Page.c_Tabs.TabStack[0].ActualTop();
	H = Page.c_Tabs.TabStack[0].ActualHeight();
	C.Style = 5;
	C.Font = F(C, "UT2SmallFont");
	C.StrLen(N, XL, YL);
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(150, 152, 158, 255));
	C.SetPos(int((WinL + WinW) * C.ClipX - XL - C.ClipX * 0.012), Y + (H - YL) / 2);
	C.DrawTextClipped(N);
}

// Диагностика (один раз): где кнопки подвала и что за фон у страницы.
function LogFoot()
{
	local int i;
	local GUIMultiComponent Ft;
	local GUIComponent B;

	bLoggedFoot = true;
	Ft = Page.t_Footer;
	if ( Page.i_Background != None )
		Log("ModernHUD: diag bg" @ Page.i_Background.Image @ Page.i_Background.bVisible);
	if ( Ft == None )
		return;
	Log("ModernHUD: diag foot" @ Ft.Class.Name @ Ft.ActualLeft() @ Ft.ActualTop() @ Ft.ActualWidth() @ Ft.ActualHeight() @ Ft.Controls.Length);
	for ( i = 0; i < Ft.Controls.Length; i++ )
	{
		B = Ft.Controls[i];
		if ( B != None )
			Log("ModernHUD: diag btn" @ B.Name @ B.bVisible @ int(B.bBoundToParent) @ int(B.bScaleToParent) @ B.WinLeft @ B.WinTop
				@ B.WinWidth @ B.WinHeight @ "act" @ B.ActualLeft() @ B.ActualTop() @ B.ActualWidth() @ B.ActualHeight()
				@ "rw" @ B.RenderWeight @ B.MenuOwner);
	}
}

// Кнопка с иконкой (браузер: Играть, Наблюдать, Обновить, Фильтры, Назад).
function AddButton(GUIButton B, Material BtnIco, optional bool bPri, optional int Tone)
{
	local int i;

	if ( B == None )
		return;
	AddSkin(B, 5);
	for ( i = 0; i < Skins.Length; i++ )
		if ( Skins[i].T == B )
		{
			Skins[i].Ico = BtnIco;
			Skins[i].bPrimary = bPri;
			Skins[i].Tone = Tone;
		}
}

// Список статистики (переопределяет MHWinLook).
function bool DrawStatList(Canvas C, GUIComponent T)
{
	return false;
}

// Строки списка серверов рисуем сами (как в демке): делегат OnDrawItem списка -> MHSkin.DrawRow.
function AddRows(UT2K4Browser_ServersList Li)
{
	local int i;
	local MHSkin S;

	if ( Li == None )
		return;
	for ( i = 0; i < Skinned.Length; i++ )
		if ( Skinned[i] == Li )
			return;
	S = new class'MHSkin';
	S.T = Li;
	S.Kind = 6;
	S.L = self;
	Li.OnDrawItem = S.DrawRow;
	Skins[Skins.Length] = S;
	Skinned[Skinned.Length] = Li;
}

function AddSkin(GUIComponent C, int Kind)
{
	local int i;
	local MHSkin S;

	for ( i = 0; i < Skinned.Length; i++ )
		if ( Skinned[i] == C )
			return;
	S = new class'MHSkin';
	S.T = C;
	S.Kind = Kind;
	S.L = self;
	C.OnDraw = S.Draw;
	Skins[Skins.Length] = S;
	Skinned[Skinned.Length] = C;
}

// Секции и флажки на всех вкладках (панели создаются при добавлении вкладок).
function Scan()
{
	local int i;

	if ( Page == None || Page.c_Tabs == None )
		return;
	for ( i = 0; i < Page.c_Tabs.TabStack.Length; i++ )
	{
		if ( Page.c_Tabs.TabStack[i] != None )
		{
			Page.c_Tabs.TabStack[i].OnDraw = SkipDraw;
			ScanTree(Page.c_Tabs.TabStack[i].MyPanel);
			BrowserLayout(UT2K4Browser_ServerListPageBase(Page.c_Tabs.TabStack[i].MyPanel));
			if ( UT2K4Browser_ServerListPageBase(Page.c_Tabs.TabStack[i].MyPanel) != None )
			{
				AddRows(UT2K4Browser_ServerListPageBase(Page.c_Tabs.TabStack[i].MyPanel).li_Server);
				HookDetail(UT2K4Browser_ServerListPageBase(Page.c_Tabs.TabStack[i].MyPanel));
			}
			News(KFMOTD(Page.c_Tabs.TabStack[i].MyPanel));
		}
	}
	// «Параметры»: своя раскладка и вид пунктов — MHSetLook (после общего Scan, чтобы мог переопределить)
	if ( bWindow )
		FitPanels();
	if ( UT2K4SettingsPage(Page) != None )
	{
		if ( !bSetDone )
		{
			bSetDone = true;
			class'MHSetLook'.static.Setup(self, UT2K4SettingsPage(Page));
		}
		class'MHSetLook'.static.Scan(self, UT2K4SettingsPage(Page));
	}
}

// Вкладки браузера со списком серверов. Пробовали как в демке (детали справа) — длинные имена серверов Sunrise
// не влезали; автор попросил детали снизу, список на всю ширину (02.11). Ориентация сплиттеров — как в KF.
// Раскладка вкладки со списком серверов (автор 03.11, после первой версии «как в демке»): сверху слева — список серверов,
// справа от него — карточка карты (название карты крупно, сервер, волна; без игроков и пинга — они есть в строке
// списка); снизу слева — игроки (во всю ширину списка: длинные ники влезают), снизу справа — параметры сервера.
// Сплиттеры KF: sp_Main сверху/снизу, sp_Detail — [игроки | параметры]; ширину списка серверов ужимаем в его OnPreDraw.
function BrowserLayout(UT2K4Browser_ServerListPageBase P)
{
	local GUIComponent T;

	// автор 03.11 (после пробы с картой справа): «верни как в оригинале, только современно» — раскладка KF как есть
	if ( P == None || P.sp_Main == None || P.sp_Detail == None || P.lb_Server == None )
		return;
	// полосы сплиттеров KF — скошенные кнопки («косая рамка», автор 03.11): не рисуем, двигать мышью можно
	P.sp_Main.bDrawSplitter = false;
	P.sp_Detail.bDrawSplitter = false;
	// рамка вкладок KF (c_Tabs браузер поднимает выше — её низ проходил поперёк параметров) — не рисуем
	if ( Page.c_Tabs != None )
	{
		Page.c_Tabs.bFillBackground = false;
		Page.c_Tabs.BackgroundStyle = None;
		Page.c_Tabs.BackgroundImage = None;
	}
	// sp_Main у KF (WinTop 0.013, высота 1.0) выходит за низ панели и налезал на подвал
	if ( KFServerListPageInternet(P) == None )
		P.sp_Main.WinHeight = 1.0 - P.sp_Main.WinTop;
	if ( bKFLayout )
		return;
	if ( P.sp_Detail.Panels[0] == P.lb_Players )
		return;
	P.sp_Main.SplitOrientation = SPLIT_Vertical;
	P.sp_Main.SplitPosition = 0.6;
	P.sp_Main.bFixedSplitter = true;
	P.sp_Main.bDrawSplitter = false;
	P.sp_Detail.SplitOrientation = SPLIT_Horizontal;
	P.sp_Detail.SplitPosition = 0.56;
	P.sp_Detail.bFixedSplitter = true;
	P.sp_Detail.bDrawSplitter = false;
	T = P.sp_Detail.Panels[0];
	P.sp_Detail.Panels[0] = P.sp_Detail.Panels[1];
	P.sp_Detail.Panels[1] = T;
	P.sp_Main.SplitterUpdatePositions();
	P.sp_Detail.SplitterUpdatePositions();
}

// Список серверов — не во всю ширину: справа карточка карты (ширина — как у колонки игроков под ним).
function bool SrvPre(Canvas C)
{
	local UT2K4Browser_ServerListPageBase P;
	local int i;
	local float W;

	P = UT2K4Browser_ServerListPageBase(ActivePanel());
	if ( P == None || P.lb_Server == None )
		return false;
	if ( P.sp_Main != None && P.sp_Main.ActualWidth() > 0 )
		P.lb_Server.WinWidth = LeftK - P.sp_Detail.SplitAreaSize / 2 / P.sp_Main.ActualWidth();
	// колонки — по новой ширине (KF считал их под всю ширину, правые уходили за край)
	if ( P.li_Server != None && P.sp_Main != None )
	{
		W = P.sp_Main.ActualWidth() * LeftK - 20;
		for ( i = 0; i < P.li_Server.ColumnWidths.Length && i < SrvCol.Length; i++ )
			P.li_Server.ColumnWidths[i] = int(W * SrvCol[i]);
	}
	return P.lb_Server.PreDrawHint(C);
}

// Фильтры «Интернета» (KFFilterPanel внизу вкладки) — по кнопке «Фильтры», как в демке; закрыты — список до низа.
function FilterShow(KFServerListPageInternet P)
{
	if ( P == None || P.FilterPanel == None || P.FilterPanel.bVisible == bFilters )
		return;
	P.FilterPanel.SetVisibility(bFilters);
	if ( bFilters )
		P.sp_Main.WinHeight = 0.876881;
	else
		P.sp_Main.WinHeight = 0.977;
	P.sp_Main.SplitterUpdatePositions();
}

// Карточка карты справа от списка: фон — Test.jpg (центр), затемнение, крупно название карты; снизу имя сервера
// и «карта | волна». Скриншотов карт нет: превью есть только у стандартных карт и грузится вместе со всей картой.
function DrawCard(Canvas C)
{
	local UT2K4Browser_ServerListPageBase P;
	local UT2K4Browser_ServersList Li;
	local int k;
	local float X, Y, W, H, XL, YL, YS, P0, TY;
	local string S, S2, Map;

	P = UT2K4Browser_ServerListPageBase(ActivePanel());
	if ( P == None || P.lb_Server == None || P.sp_Main == None )
		return;
	X = P.lb_Server.ActualLeft() + P.lb_Server.ActualWidth() + P.sp_Detail.SplitAreaSize;
	Y = P.lb_Server.ActualTop();
	W = P.sp_Main.ActualLeft() + P.sp_Main.ActualWidth() - X;
	H = P.lb_Server.ActualHeight();
	if ( W < 40 || H < 40 )
		return;
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 1;
	C.DrawColor = RGBA(90, 90, 96, 255);
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHBrowserBg', W, H, 512 - W / 2, 256 - H / 2, W, H);
	C.Style = 5;
	Rect(C, X, Y, W, H, RGBA(8, 8, 10, 90));
	Rect(C, X, Y + H * 0.52, W, H * 0.48, RGBA(8, 8, 10, 170));   // снизу темнее — под текст
	Frame(C, X, Y, W, H, RGBA(255, 255, 255, 24));
	Rect(C, X, Y, W, 2, Accent);
	P0 = int(H * 0.07);
	Li = P.li_Server;
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YS);
	if ( Li == None || Li.Index < 0 || Li.Index >= Li.SortData.Length )
	{
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(150, 152, 158, 255));
		S = class'MHSetSkin'.static.FitS(C, NoSelText, W - 2 * P0);
		C.StrLen(S, XL, YL);
		C.SetPos(X + (W - XL) / 2, Y + (H - YS) / 2);
		C.DrawTextClipped(S);
		return;
	}
	k = Li.SortData[Li.Index].SortItem;
	if ( k < 0 || k >= Li.Servers.Length )
		return;
	// карта — крупно по центру верхней части
	Map = class'MHMainLook'.static.NoColor(Li.Servers[k].MapName);
	C.Font = F(C, "UT2LargeFont");
	C.StrLen(Map, XL, YL);
	if ( XL > W - 2 * P0 )
	{
		C.Font = F(C, "UT2MenuFont");
		C.StrLen(Map, XL, YL);
	}
	S = class'MHSetSkin'.static.FitS(C, class'MHMainLook'.static.Upper(Map), W - 2 * P0);
	C.StrLen(S, XL, YL);
	C.DrawColor = RGBA(255, 255, 255, 235);
	C.SetPos(X + (W - XL) / 2, Y + H * 0.3 - YL / 2);
	C.DrawTextClipped(S);
	// снизу: сервер (до двух строк), волна
	S = class'MHMainLook'.static.NoColor(Li.Servers[k].ServerName);
	C.Font = F(C, "UT2MenuFont");
	C.StrLen("Ag", XL, YL);
	if ( YL * 2 + YS * 1.3 + P0 * 2 > H * 0.5 )
	{
		C.Font = F(C, "UT2SmallFont");
		YL = YS;
	}
	S2 = class'MHMainLook'.static.Wrap(C, S, W - 2 * P0);
	TY = Y + H - P0 - YS * 1.2 - YL * 2;
	if ( S2 == "" )
		TY += YL;
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(244, 245, 247, 255));
	C.SetPos(X + P0, TY);
	C.DrawTextClipped(S);
	if ( S2 != "" )
	{
		C.SetPos(X + P0, TY + YL);
		C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, S2, W - 2 * P0));
	}
	S = Map;
	if ( Li.Servers[k].FinalWave > 0 )
		S = S $ "  |  " $ WaveText @ Li.Servers[k].CurrentWave $ " / " $ Li.Servers[k].FinalWave;
	C.Font = F(C, "UT2SmallFont");
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(150, 152, 158, 255));
	C.SetPos(X + P0, Y + H - P0 - YS);
	C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, S, W - 2 * P0));
}

// Строки игроков и параметров — свои (как в демке): тёмные полосы, ник цветом сервера слева, числа справа.
function HookDetail(UT2K4Browser_ServerListPageBase P)
{
	local int i;
	local MHSkin S;

	if ( P == None )
		return;
	if ( P.li_Players != None )
	{
		for ( i = 0; i < Skinned.Length; i++ )
			if ( Skinned[i] == P.li_Players )
				break;
		if ( i == Skinned.Length )
		{
			S = new class'MHSkin';
			S.T = P.li_Players;
			S.Kind = 11;
			S.L = self;
			P.li_Players.OnDrawItem = S.DrawDet;
			Skins[Skins.Length] = S;
			Skinned[Skinned.Length] = P.li_Players;
		}
	}
	if ( P.li_Rules != None )
	{
		for ( i = 0; i < Skinned.Length; i++ )
			if ( Skinned[i] == P.li_Rules )
				break;
		if ( i == Skinned.Length )
		{
			S = new class'MHSkin';
			S.T = P.li_Rules;
			S.Kind = 12;
			S.L = self;
			P.li_Rules.OnDrawItem = S.DrawDet;
			Skins[Skins.Length] = S;
			Skinned[Skinned.Length] = P.li_Rules;
		}
	}
}

function DrawDetRow(Canvas C, GUIComponent T, int Kind, int i, float X, float Y, float W, float H, bool bSel)
{
	local UT2K4Browser_PlayersList PL;
	local UT2K4Browser_RulesList RL;
	local int k;
	local float CL, CW;

	C.Style = 5;
	if ( i % 2 == 1 )
		Rect(C, X, Y, W, H, RGBA(255, 255, 255, 6));
	if ( bSel )
		Rect(C, X, Y, W, H, RGBA(255, 255, 255, 14));
	Rect(C, X, Y + H - 1, W, 1, RGBA(255, 255, 255, 8));
	PL = UT2K4Browser_PlayersList(T);
	RL = UT2K4Browser_RulesList(T);
	if ( PL != None )
	{
		if ( i >= PL.SortData.Length )
			return;
		k = PL.SortData[i].SortItem;
		if ( k < 0 || k >= PL.Players.Length )
			return;
		C.Font = PL.Style.Fonts[int(PL.FontScale) * 5].GetFont(C.SizeX);
		PlayerCols(PL);
		// по колонкам KF: ник (цвета Sunrise — стилем списка), счёт, пинг с палочками
		PL.GetCellLeftWidth(0, CL, CW);
		PL.Style.DrawText(C, MSAT_Blurry, CL + 4, Y, CW - 8, H, TXTA_Left, PL.Players[k].PlayerName, PL.FontScale);
		PL.GetCellLeftWidth(1, CL, CW);
		Cell(C, Group(string(PL.Players[k].Score)), CL + 4, Y, H, class'MHMainLook'.static.Tint(RGBA(220, 222, 226, 255)));
		// рейтинг — как KF: число, если сервер его прислал (StatsID)
		if ( PL.Players[k].StatsID != 0 )
		{
			PL.GetCellLeftWidth(2, CL, CW);
			Cell(C, string(PL.Players[k].StatsID & 268435456), CL + 4, Y, H, class'MHMainLook'.static.Tint(RGBA(160, 162, 168, 255)));
		}
		PL.GetCellLeftWidth(3, CL, CW);
		PingCell(C, PL.Players[k].Ping, CL + 4, Y, H);
	}
	else if ( RL != None )
	{
		if ( i >= RL.SortData.Length )
			return;
		k = RL.SortData[i].SortItem;
		if ( k < 0 || k >= RL.Rules.Length )
			return;
		C.Font = RL.Style.Fonts[int(RL.FontScale) * 5].GetFont(C.SizeX);
		RL.GetCellLeftWidth(0, CL, CW);
		Cell(C, class'MHSetSkin'.static.FitS(C, RL.LocalizeRules(RL.Rules[k].Key), CW - 8), CL + 4, Y, H,
			class'MHMainLook'.static.Tint(RGBA(150, 152, 158, 255)));
		RL.GetCellLeftWidth(1, CL, CW);
		Cell(C, class'MHSetSkin'.static.FitS(C, RL.LocalizeRules(RL.Rules[k].Value), CW - 8), CL + 4, Y, H,
			class'MHMainLook'.static.Tint(RGBA(226, 228, 232, 255)));
	}
}

// Колонки игроков — как у KF (доли из User.ini, их можно двигать); если в сумме шире списка (в KF у «Друзей» 107%) —
// ужимаем пропорционально, иначе «Пинг» вылезал за рамку.
function PlayerCols(UT2K4Browser_PlayersList PL)
{
	local GUIMultiColumnListBox LB;
	local float W, Sum, K;
	local int i;

	LB = GUIMultiColumnListBox(PL.MenuOwner);
	W = PL.ActualWidth() - 4;
	if ( LB == None || W < 100 || LB.HeaderColumnPerc.Length == 0 )
		return;
	for ( i = 0; i < LB.HeaderColumnPerc.Length; i++ )
		Sum += LB.HeaderColumnPerc[i];
	K = 1.0;
	if ( Sum > 1.0 )
		K = 1.0 / Sum;
	for ( i = 0; i < PL.ColumnWidths.Length && i < LB.HeaderColumnPerc.Length; i++ )
		PL.ColumnWidths[i] = int(W * LB.HeaderColumnPerc[i] * K);
	// пинг (палочки и число, подпись «ПИНГ») — не уже 70 px, недостающее — у колонки ника
	if ( PL.ColumnWidths.Length >= 4 && PL.ColumnWidths[3] < 70 && PL.ColumnWidths[0] > 140 )
	{
		PL.ColumnWidths[0] -= 70 - PL.ColumnWidths[3];
		PL.ColumnWidths[3] = 70;
	}
}

function LogBox(string N, GUIComponent Co)
{
	if ( Co != None )
		Log("ModernHUD: box" @ N @ int(Co.ActualLeft()) @ int(Co.ActualTop()) @ int(Co.ActualWidth()) @ int(Co.ActualHeight())
			@ Co.WinTop @ Co.WinHeight @ int(Co.bBoundToParent) @ Co.StyleName);
}

// Пинг: три палочки (<100 зелёный, <200 оранжевый, иначе красный) и число; 9999 — «...» (ещё нет ответа).
function PingCell(Canvas C, int Ping, float X, float Y, float H)
{
	local int k, Bars;
	local string S;
	local Color PC;

	if ( Ping >= 9999 || Ping < 0 )
	{
		S = "...";
		PC = class'MHMainLook'.static.Tint(RGBA(110, 112, 118, 255));
	}
	else
	{
		S = string(Ping);
		if ( Ping < 100 )
		{
			Bars = 3;
			PC = RGBA(79, 209, 107, 255);
		}
		else if ( Ping < 200 )
		{
			Bars = 2;
			PC = RGBA(255, 150, 50, 255);
		}
		else
		{
			Bars = 1;
			PC = RGBA(255, 90, 79, 255);
		}
	}
	for ( k = 0; k < 3; k++ )
	{
		if ( k < Bars )
			Rect(C, X + k * 5, Y + H / 2 + 6 - (5 + k * 4), 3, 5 + k * 4, PC);
		else
			Rect(C, X + k * 5, Y + H / 2 + 6 - (5 + k * 4), 3, 5 + k * 4, RGBA(255, 255, 255, 40));
	}
	Cell(C, S, X + 20, Y, H, class'MHMainLook'.static.Tint(RGBA(190, 192, 198, 255)));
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

// ---------- кнопки-двойники подвала ----------

function AddPx(GUIButton O, Material I, bool bPri, int Side, int Act, optional string Cap)
{
	local GUIButton B;
	local int n;

	B = GUIButton(Page.AddComponent("XInterface.GUIButton"));
	if ( B == None )
		return;
	B.Caption = Cap;
	if ( O != None )
		B.Caption = O.Caption;
	B.OnClick = PxClick;
	B.bNeverFocus = true;
	B.bTabStop = false;
	B.bBoundToParent = false;
	B.bScaleToParent = false;
	B.WinWidth = 0;
	B.WinHeight = 0;
	AddButton(B, I, bPri);
	n = PxB.Length;
	PxB[n] = B;
	PxO[n] = O;
	PxAct[n] = Act;
	PxSide[n] = Side;
	HideOrig(O);
}

// Оригинал KF — за экран (обработчики, доступность и подпись остаются у него).
function HideOrig(GUIButton O)
{
	if ( O == None )
		return;
	O.bBoundToParent = false;
	O.bScaleToParent = false;
	O.WinTop = -3000;
	O.WinHeight = 4;
	O.OnDraw = SkipDraw;
}


// Reject a missing property/error response instead of silently converting it to false.
// UE2 supports both its localized GTrue/GFalse strings and numeric booleans.
function int ReadBoolText(string Text)
{
	while ( Len(Text) > 0 && (Left(Text, 1) == " " || Left(Text, 1) == Chr(9)
		|| Left(Text, 1) == Chr(10) || Left(Text, 1) == Chr(13)) )
		Text = Mid(Text, 1);
	while ( Len(Text) > 0 && (Right(Text, 1) == " " || Right(Text, 1) == Chr(9)
		|| Right(Text, 1) == Chr(10) || Right(Text, 1) == Chr(13)) )
		Text = Left(Text, Len(Text) - 1);
	if ( Text ~= "True" || Text == "1" || Text ~= string(true) )
		return 1;
	if ( Text ~= "False" || Text == "0" || Text ~= string(false) )
		return 0;
	return -1;
}

function Object GraphicsObject(byte Kind, PlayerController PC, optional string RenderClass)
{
	local Engine E;

	if ( PC == None )
		return None;
	if ( Kind == 2 )
		return PC;
	if ( Kind == 3 )
		return KFHumanPawn(PC.Pawn);
	if ( GraphicsEngine == None )
		foreach AllObjects(class'Engine', E)
			if ( E.Client != None || E.GRenDev != None )
			{
				GraphicsEngine = E;
				break;
			}
	if ( GraphicsEngine == None )
		return None;
	if ( Kind == 1 )
	{
		if ( GraphicsEngine.GRenDev != None && (RenderClass == ""
			|| string(GraphicsEngine.GRenDev.Class) ~= RenderClass) )
			return GraphicsEngine.GRenDev;
		return None;
	}
	return GraphicsEngine.Client;
}

function string GraphicsClass(KFTab_DetailSettings D, byte Kind, Object Target)
{
	if ( Kind == 2 )
		return "KFMod.KFPlayerController";
	if ( Kind == 3 )
		return "KFMod.KFHumanPawn";
	if ( Target != None )
		return string(Target.Class);
	// sRenDevD is KF's last successfully initialized backend, unlike the combo's
	// pending selection. Never broadcast a renderer property to other drivers.
	if ( Kind == 1 )
	{
		if ( D != None )
			return D.sRenDevD;
		return "";
	}
	return "ini:Engine.Engine.ViewportManager";
}

function int ReadGraphicsToggle(KFTab_DetailSettings D, string Key, byte Kind)
{
	local PlayerController PC;
	local Object Target;
	local string Path, Raw;
	local int Stored;

	if ( D == None )
		return -1;
	PC = D.PlayerOwner();
	if ( PC == None )
		return -1;
	Target = GraphicsObject(Kind, PC, D.sRenDevD);
	Path = GraphicsClass(D, Kind, Target);
	if ( Target != None )
		Raw = Target.GetPropertyText(Key);
	else if ( Path != "" )
		Raw = PC.ConsoleCommand("get " $ Path $ " " $ Key);
	Stored = ReadBoolText(Raw);
	if ( Stored >= 0 )
		return Stored;
	Log("ModernHUD: graphics read unavailable key=" $ Key $ " class=" $ Path $ " raw=" $ Raw);
	return -1;
}

function bool ApplyGraphicsToggle(KFTab_DetailSettings D, string Key, byte Kind, bool Value)
{
	local PlayerController PC;
	local Object Target;
	local string Path, Raw;
	local int Stored;

	if ( D == None || ReadGraphicsToggle(D, Key, Kind) < 0 )
		return false;
	PC = D.PlayerOwner();
	Target = GraphicsObject(Kind, PC, D.sRenDevD);
	Path = GraphicsClass(D, Kind, Target);
	if ( Path == "" )
		return false;
	// Update the class defaults as well as the exact live object; saving only the
	// ini alias leaves a live device able to write its old value back on shutdown.
	PC.ConsoleCommand("set " $ Path $ " " $ Key $ " " $ int(Value));
	Target = GraphicsObject(Kind, PC, D.sRenDevD);
	if ( Target != None )
	{
		Target.SetPropertyText(Key, string(int(Value)));
		// Actor defaults were saved by the base-class SET above. Saving the live
		// PC/pawn would also serialize unrelated config fields changed by gameplay.
		if ( Kind < 2 )
			Target.SaveConfig();
		Raw = Target.GetPropertyText(Key);
	}
	else
		Raw = PC.ConsoleCommand("get " $ Path $ " " $ Key);
	Stored = ReadBoolText(Raw);
	if ( Stored < 0 || Stored != int(Value) )
	{
		Log("ModernHUD: graphics apply mismatch key=" $ Key $ " class=" $ Path
			$ " requested=" $ int(Value) $ " raw=" $ Raw);
		return false;
	}
	Log("ModernHUD: graphics applied key=" $ Key $ " class=" $ Path
		$ " requested=" $ int(Value) $ " readback=" $ Stored);
	return true;
}

function SavePanel(GUITabPanel P)
{
	local KFTab_DetailSettings D;
	local MHDetailToggle Toggle;
	local int i;

	if ( P == None )
		return;
	// Call SaveSettings on known tab types (KF extends UT2K4/GUI2K4 bases).
	if ( KFTab_DetailSettings(P) != None )
	{
		D = KFTab_DetailSettings(P);
		for ( i = 0; i < Skins.Length; i++ )
		{
			Toggle = MHDetailToggle(Skins[i]);
			if ( Toggle != None && Toggle.Detail == D )
				Toggle.SyncPending();
		}
		D.SaveSettings();
		for ( i = 0; i < Skins.Length; i++ )
		{
			Toggle = MHDetailToggle(Skins[i]);
			if ( Toggle != None && Toggle.Detail == D )
				Toggle.Commit();
		}
		return;
	}
	if ( UT2K4Tab_DetailSettings(P) != None ) { UT2K4Tab_DetailSettings(P).SaveSettings(); return; }
	if ( KFAudioSettingsTab(P) != None ) { KFAudioSettingsTab(P).SaveSettings(); return; }
	if ( UT2K4Tab_AudioSettings(P) != None ) { UT2K4Tab_AudioSettings(P).SaveSettings(); return; }
	if ( KFGameSettings(P) != None ) { KFGameSettings(P).SaveSettings(); return; }
	if ( KFHudSettings(P) != None ) { KFHudSettings(P).SaveSettings(); return; }
	if ( KFTab_Controls(P) != None ) { KFTab_Controls(P).SaveSettings(); return; }
	if ( KFInputSettings(P) != None ) { KFInputSettings(P).SaveSettings(); return; }
}

function SaveAllSettingsTabs()
{
	local int i;
	local UT2K4SettingsPage SP;

	SP = UT2K4SettingsPage(Page);
	if ( SP == None || SP.c_Tabs == None )
		return;
	Log("ModernHUD: settings SaveAllSettingsTabs");
	for ( i = 0; i < SP.c_Tabs.TabStack.Length; i++ )
		if ( SP.c_Tabs.TabStack[i] != None && SP.c_Tabs.TabStack[i].MyPanel != None )
			SavePanel(SP.c_Tabs.TabStack[i].MyPanel);
}

function bool PxClick(GUIComponent Sender)
{
	local int i;

	for ( i = 0; i < PxB.Length; i++ )
		if ( PxB[i] == Sender )
		{
			if ( PxAct[i] == 1 )
				bFilters = !bFilters;
			else if ( PxAct[i] == 2 && UT2K4ServerBrowser(Page) != None )
				UT2K4ServerBrowser(Page).SpectateClicked();
			else if ( PxAct[i] == 3 )
				Controller.CloseMenu(false);
			else if ( PxAct[i] == 4 && UT2K4SettingsPage(Page) != None )
			{
				Log("ModernHUD: settings footer Back -> BackButtonClicked");
				SaveAllSettingsTabs();
				UT2K4SettingsPage(Page).BackButtonClicked();
			}
			else if ( PxAct[i] == 5 && UT2K4SettingsPage(Page) != None )
			{
				Log("ModernHUD: settings footer Defaults -> DefaultsButtonClicked");
				UT2K4SettingsPage(Page).DefaultsButtonClicked();
			}
			else if ( PxO[i] != None )
				return PxO[i].OnClick(PxO[i]);
			return true;
		}
	return false;
}

// Раскладка двойников в подвале окна (пиксели), каждый кадр: подпись и доступность — от оригинала.
function LayPx(Canvas C)
{
	local int i;
	local float H, Y, XL, YL, W;
	local GUIButton B, O;
	local bool bOn;
	local UT2K4Browser_ServersList Li;

	H = int(FtH * C.ClipY * 0.62);
	Y = int((WinT + WinH - FtH) * C.ClipY + (FtH * C.ClipY - H) / 2);
	PxL = int(WinL * C.ClipX + 0.012 * C.ClipX);
	PxR = int((WinL + WinW) * C.ClipX - 0.012 * C.ClipX);
	C.Font = F(C, "UT2SmallFont");
	Li = ActiveList();
	for ( i = 0; i < PxB.Length; i++ )
	{
		B = PxB[i];
		O = PxO[i];
		bOn = true;
		if ( O != None )
		{
			B.Caption = O.Caption;
			B.bVisible = O.bVisible;
			bOn = O.MenuState != MSAT_Disabled;
			HideOrig(O);
		}
		else if ( PxAct[i] == 1 )
			B.bVisible = KFServerListPageInternet(ActivePanel()) != None;
		else if ( PxAct[i] == 2 )
			bOn = Li != None && Li.Index >= 0 && Li.Index < Li.SortData.Length;
		if ( !bOn )
			B.MenuState = MSAT_Disabled;
		else if ( B.MenuState == MSAT_Disabled )
			B.MenuState = MSAT_Blurry;
		if ( !B.bVisible )
			continue;
		C.StrLen(class'MHMainLook'.static.Upper(B.Caption), XL, YL);
		W = int(XL + H * 0.45 + H * 1.6);
		B.WinTop = Y;
		B.WinHeight = H;
		B.WinWidth = W;
		if ( PxSide[i] == 0 )
		{
			B.WinLeft = PxL;
			PxL += W + int(H * 0.25);
		}
		else
		{
			B.WinLeft = PxR - W;
			PxR = B.WinLeft - int(H * 0.25);
		}
	}
}

function GUIComponent ActivePanel()
{
	if ( Page == None || Page.c_Tabs == None || Page.c_Tabs.ActiveTab == None )
		return None;
	return Page.c_Tabs.ActiveTab.MyPanel;
}

// Вкладка «Новости» (KFMOTD): сайта новостей KF давно нет, а KF по таймеру дописывает «Could not connect to news
// server» каждую секунду (адрес мы подменили, MOTD в menu_style_patch). Останавливаем таймер, пишем своё.
function News(KFMOTD M)
{
	if ( M == None || M.myMOTD == NewsText )
		return;
	M.KillTimer();
	M.myMOTD = NewsText;
	if ( M.lb_MOTD != None && M.lb_MOTD.MyScrollText != None )
		M.lb_MOTD.MyScrollText.SetContent(NewsText);
}

function ScanTree(GUIComponent C)
{
	local int i;
	local GUIMultiComponent MC;

	if ( C == None )
		return;
	if ( GUISectionBackground(C) != None )
		AddSkin(C, 1);
	else if ( GUICheckBoxButton(C) != None )
		AddSkin(C, 2);
	else if ( GUIMultiColumnListHeader(C) != None )
		AddSkin(C, 4);
	else if ( GUIScrollText(C) != None )
		AddSkin(C, 14);
	else if ( KFPerkProgressList(C) != None )
		HookReq(KFPerkProgressList(C));
	MC = GUIMultiComponent(C);
	if ( MC != None )
		for ( i = 0; i < MC.Controls.Length; i++ )
			ScanTree(MC.Controls[i]);
}

function bool SkipDraw(Canvas C)
{
	return true;
}

// ---------- отрисовка ----------

function Font F(Canvas C, string N)
{
	return Controller.GetMenuFont(N).GetFont(C.ClipX);
}

function Rect(Canvas C, float X, float Y, float W, float H, Color Col)
{
	C.DrawColor = Col;
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHWhite', W, H, 0, 0, 8, 8);
}

function Frame(Canvas C, float X, float Y, float W, float H, Color Col)
{
	Rect(C, X, Y, W, 1, Col);
	Rect(C, X, Y + H - 1, W, 1, Col);
	Rect(C, X, Y, 1, H, Col);
	Rect(C, X + W - 1, Y, 1, H, Col);
}

function Color Mix(Color A, Color B, float K)
{
	local Color R;

	R.R = byte(float(A.R) + (float(B.R) - float(A.R)) * K);
	R.G = byte(float(A.G) + (float(B.G) - float(A.G)) * K);
	R.B = byte(float(A.B) + (float(B.B) - float(A.B)) * K);
	R.A = 255;
	return R;
}

// Светлый цвет (жёлтый, белый): текст на нём — тёмный.
static function bool Light(Color C)
{
	return 0.299 * C.R + 0.587 * C.G + 0.114 * C.B > 160;
}

// Цвет без Canvas.MakeColor: тот при A = 0 ставит 255 — «прозрачное» рисовалось сплошным (полоса акцента в блоке
// ModernHUD «Параметров», 03.11).
function Color RGBA(int R, int G, int B, int A)
{
	local Color C;

	C.R = Clamp(R, 0, 255);
	C.G = Clamp(G, 0, 255);
	C.B = Clamp(B, 0, 255);
	C.A = Clamp(A, 0, 255);
	return C;
}

// Выбранная строка списка серверов (стиль BrowserListSelection) шрифтом крупнее обычных строк и налезала на соседнюю
// колонку — даём ей шрифты обычной строки (ServerBrowserGrid).
function SelFont()
{
	local GUIStyles Sel, Grid;
	local GUI.eFontScale FS;
	local int i;

	Sel = Controller.GetStyle("BrowserListSelection", FS);
	Grid = Controller.GetStyle("ServerBrowserGrid", FS);
	if ( Sel == None || Grid == None )
		return;
	for ( i = 0; i < 15; i++ )
		Sel.Fonts[i] = Grid.Fonts[i];
}

function bool BackDraw(Canvas C)
{
	// тёмная подложка окна под вкладками и панелями (в браузере фон-картинка была слишком светлой и пёстрой)
	if ( UT2K4ServerBrowser(Page) != None )
	{
		C.Style = 5;
		Rect(C, Page.c_Tabs.ActualLeft(), Page.c_Tabs.ActualTop(), Page.c_Tabs.ActualWidth(), Page.c_Tabs.ActualHeight(),
			RGBA(10, 10, 12, 0));
	}
	return false;
}

// Вкладки: рисуем все сразу поверх панелей (кнопки вкладок сами не рисуются), под рядом — тонкая линия.
function TabsDraw(Canvas C)
{
	local int i;
	local GUITabButton B;
	local float X, Y, W, H, S, XL, YL, X0, X1, Bottom;
	local string Cap;
	local bool bOn, bHot;

	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	X0 = 100000;
	X1 = 0;
	// ряд вкладок — своя тёмная полоса (под ним может быть край панели)
	if ( Page.c_Tabs.TabStack.Length > 0 && Page.c_Tabs.TabStack[0] != None && Page.c_Tabs.TabStack[0].bVisible )
		Rect(C, Page.c_Tabs.ActualLeft(), Page.c_Tabs.TabStack[0].ActualTop(), Page.c_Tabs.ActualWidth(),
			Page.c_Tabs.TabStack[0].ActualHeight(), RGBA(12, 12, 14, 240));
	for ( i = 0; i < Page.c_Tabs.TabStack.Length; i++ )
	{
		B = Page.c_Tabs.TabStack[i];
		if ( B == None || !B.bVisible )
			continue;
		X = B.ActualLeft();
		Y = B.ActualTop();
		W = B.ActualWidth();
		H = B.ActualHeight();
		X0 = FMin(X0, X);
		X1 = FMax(X1, X + W);
		Bottom = Y + H;
		bOn = B == Page.c_Tabs.ActiveTab;
		bHot = B.MenuState == MSAT_Watched || B.MenuState == MSAT_Pressed;
		if ( bOn )
			Rect(C, X, Y, W, H, RGBA(Accent.R, Accent.G, Accent.B, 22));
		else if ( bHot )
			Rect(C, X, Y, W, H, RGBA(255, 255, 255, 10));

		Cap = class'MHMainLook'.static.Upper(B.Caption);
		// счётчик серверов на вкладке (как в демке)
		if ( UT2K4Browser_ServerListPageBase(B.MyPanel) != None && UT2K4Browser_ServerListPageBase(B.MyPanel).li_Server != None
			&& UT2K4Browser_ServerListPageBase(B.MyPanel).li_Server.ItemCount > 0 )
			Cap = Cap $ "  " $ UT2K4Browser_ServerListPageBase(B.MyPanel).li_Server.ItemCount;
		C.Font = F(C, "UT2SmallFont");
		C.StrLen(Cap, XL, YL);
		S = int(H * 0.6);
		X = X + (W - (S + H * 0.25 + XL)) / 2;
		if ( i < 6 && TabIco[i] != None )
		{
			if ( bOn )
				C.DrawColor = Mix(Accent, RGBA(255, 255, 255, 255), 0.25);
			else
				C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
			C.SetPos(X, Y + (H - S) / 2);
			C.DrawTile(TabIco[i], S, S, 0, 0, 128, 128);
		}
		if ( bOn || bHot )
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(240, 241, 244, 255));
		else
			C.DrawColor = class'MHMainLook'.static.Tint(RGBA(150, 152, 158, 255));
		C.SetPos(X + S + H * 0.25, Y + (H - YL) / 2);
		C.DrawTextClipped(Cap);
		if ( bOn )
			Rect(C, B.ActualLeft() + H * 0.2, Bottom - 2, W - H * 0.4, 2, Accent);
	}
	if ( X1 > X0 )
		Rect(C, Page.c_Tabs.ActualLeft(), Bottom, Page.c_Tabs.ActualWidth(), 1, RGBA(255, 255, 255, 22));
	if ( UT2K4ServerBrowser(Page) != None )
	{
		// Test.jpg просвечивает сквозь списки (как в демке): сложением — тёмное ничего не добавляет, тыквы проступают
		C.Style = 3;   // STY_Translucent
		C.DrawColor = RGBA(70, 70, 74, 255);
		C.SetPos(0, 0);
		C.DrawTile(Texture'MHBrowserBg', C.ClipX, C.ClipY, 0, 0, 1024, 512);
		C.Style = 5;
	}
}

function bool DrawHeader(Canvas C, GUIHeader Hd)
{
	local float X, Y, W, H, S, XL, YL, TX, TabTop;
	local string Sub;

	Accent = class'MHMainLook'.static.AccentColor();
	X = Hd.ActualLeft();
	Y = Hd.ActualTop();
	W = Hd.ActualWidth();
	H = Hd.ActualHeight();
	// в браузере заголовок выше ряда вкладок и залезает на него — рисуем только над вкладками
	if ( Page.c_Tabs != None && Page.c_Tabs.TabStack.Length > 0 && Page.c_Tabs.TabStack[0] != None )
	{
		TabTop = Page.c_Tabs.TabStack[0].ActualTop();
		if ( TabTop > Y + 8 && TabTop < Y + H )
			H = TabTop - Y;
	}
	Rect(C, X, Y, W, H, RGBA(12, 12, 14, 235));
	// линия акцента снизу, к краям гаснет
	C.DrawColor = RGBA(Accent.R, Accent.G, Accent.B, 200);
	C.SetPos(X + W / 2, Y + H - 1);
	C.DrawTile(Texture'MHGradH', W / 2, 1, 0, 0, 256, 4);
	C.SetPos(X, Y + H - 1);
	C.DrawTile(Texture'MHGradH', W / 2, 1, 256, 0, -256, 4);   // левая половина — зеркально

	S = H * 0.62;
	TX = X + H * 0.35;
	Rect(C, TX, Y + (H - S) / 2, S, S, RGBA(Accent.R, Accent.G, Accent.B, 40));
	Frame(C, TX, Y + (H - S) / 2, S, S, Accent);
	C.DrawColor = Mix(Accent, RGBA(255, 255, 255, 255), 0.25);
	C.SetPos(TX + S * 0.2, Y + (H - S) / 2 + S * 0.2);
	if ( Icon != None )
		C.DrawTile(Icon, S * 0.6, S * 0.6, 0, 0, 128, 128);

	TX += S + H * 0.3;
	Sub = Subtitle;
	if ( Page.c_Tabs != None && Page.c_Tabs.ActiveTab != None )
		Sub = Page.c_Tabs.ActiveTab.Caption;
	else if ( Hd.Caption != "" )
		Sub = Hd.Caption;
	// «Параметры»: две строки, как в демке — крупно название, под ним вкладка
	if ( bWindow )
	{
		C.Font = F(C, "UT2SmallFont");
		C.StrLen("Ag", XL, TabTop);
		C.Font = F(C, "UT2LargeFont");
		C.StrLen("Ag", XL, YL);
	}
	// две строки не влезают (браузер: ряд вкладок выше и срезает заголовок, подпись налезала на вкладки) — в одну
	if ( bWindow && YL + TabTop <= H * 0.96 )
	{
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(240, 241, 244, 255));
		C.SetPos(TX, Y + (H - YL - TabTop) / 2);
		C.DrawTextClipped(Title);
		C.Font = F(C, "UT2SmallFont");
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
		C.SetPos(TX, Y + (H - YL - TabTop) / 2 + YL);
		C.DrawTextClipped(Sub);
		return true;
	}
	C.Font = F(C, "UT2MenuFont");
	C.StrLen(Title, XL, YL);
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(240, 241, 244, 255));
	C.SetPos(TX, Y + (H - YL) / 2);
	C.DrawTextClipped(Title);
	TX += XL + H * 0.35;

	C.Font = F(C, "UT2SmallFont");
	C.StrLen(Sub, XL, YL);
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(TX, Y + (H - YL) / 2 + 1);
	C.DrawTextClipped("|  " $ Sub);
	return true;
}

// Секция: тёмная панель, тонкая рамка, подпись заглавными цветом акцента в шапке.
// «Печатная машинка» KF (GUIScrollText): пока текст печатается, KF рисует в конце серый квадрат. Печать оставляем
// (таймер KF, VisibleLines/VisibleChars), строки рисуем тем же стилем, а курсор — тонкой мигающей чертой акцента.
// Напечатано (bStopped) или печать выключена — рисует KF как обычно.
function bool DrawTeletype(Canvas C, GUIScrollText T)
{
	local int i, VL, VC;
	local float X, Y, W, XL, YL, Tm;
	local string S;

	if ( T == None || T.Style == None || T.bNoTeletype || T.ItemCount == 0 || T.GetPropertyText("bStopped") ~= "True" )
		return false;
	VL = int(T.GetPropertyText("VisibleLines"));
	VC = int(T.GetPropertyText("VisibleChars"));
	X = T.ActualLeft();
	W = T.ActualWidth();
	Accent = class'MHMainLook'.static.AccentColor();
	for ( i = T.Top; i < T.ItemCount && i < T.Top + Max(1, T.ItemsPerPage) && i <= VL; i++ )
	{
		Y = T.ActualTop() + (i - T.Top) * T.ItemHeight;
		S = T.StringElements[i];
		if ( i == VL )
			S = Left(S, VC);
		if ( S != "" )
			T.Style.DrawText(C, T.MenuState, X, Y, W, T.ItemHeight, T.TextAlign, S, T.FontScale);
		// допечатано (последняя строка целиком) — без курсора
		if ( i == VL && !(VL >= T.ItemCount - 1 && VC >= Len(T.StringElements[i])) )
		{
			XL = 0;
			YL = T.ItemHeight;
			if ( S != "" )
				T.Style.TextSize(C, T.MenuState, S, XL, YL, T.FontScale);
			Tm = 0;
			if ( T.PlayerOwner() != None )
				Tm = T.PlayerOwner().Level.TimeSeconds;
			// мигает 2 раза в секунду
			if ( int(Tm * 4) % 2 == 0 )
				Rect(C, X + XL + 2, Y + (T.ItemHeight - YL * 0.8) / 2, 2, YL * 0.8, Accent);
		}
	}
	return true;
}

function HookReq(KFPerkProgressList Li)
{
	local int i;
	local MHSkin S;

	for ( i = 0; i < Skinned.Length; i++ )
		if ( Skinned[i] == Li )
			return;
	S = new class'MHSkin';
	S.T = Li;
	S.Kind = 13;
	S.L = self;
	Li.OnDrawItem = S.DrawReq;
	Skins[Skins.Length] = S;
	Skinned[Skinned.Length] = Li;
}

// Требование до следующего уровня: тёмная карточка, текст мелко до 2 строк (длиннее — «…»), внизу полоса янтарём,
// над её правым краем «27.8M/31.0M».
function DrawReqRow(Canvas C, GUIComponent T, int i, float X, float Y, float W, float H)
{
	local KFPerkProgressList Li;
	local array<string> Lines;
	local float P, XL, YS, PW, BY, TW, TY, BW;
	local string S, S2;
	local int k, j, n;

	Li = KFPerkProgressList(T);
	if ( Li == None || i < 0 || i >= Li.RequirementString.Length )
		return;
	C.Style = 5;
	P = int(H * 0.06);
	H -= P;
	Rect(C, X, Y, W, H, RGBA(22, 22, 26, 235));
	Frame(C, X, Y, W, H, RGBA(255, 255, 255, 18));
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("Ag", XL, YS);
	S = "";
	if ( i < Li.RequirementProgressString.Length )
		S = Li.RequirementProgressString[i];
	C.StrLen(S, PW, XL);
	TW = W - H * 0.3;
	C.WrapStringToArray(class'MHMainLook'.static.NoColor(Li.RequirementString[i]), Lines, TW);
	// строк текста — сколько влезает над строкой полосы (обычно 2)
	n = Clamp(int((H - YS - 4) / YS), 1, 2);
	TY = Y + (H - YS * (n + 1)) / 2;
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(225, 227, 232, 255));
	for ( k = 0; k < Lines.Length && k < n; k++ )
	{
		C.SetPos(X + H * 0.15, TY + k * YS);
		if ( k == n - 1 && Lines.Length > n )
		{
			S2 = Lines[k];
			for ( j = k + 1; j < Lines.Length; j++ )
				S2 = S2 $ " " $ Lines[j];
			C.DrawTextClipped(class'MHSetSkin'.static.FitS(C, S2, TW));
		}
		else
			C.DrawTextClipped(Lines[k]);
	}
	// нижняя строка: полоса янтарём, справа от неё «27.8M/31.0M»
	BY = TY + n * YS;
	C.DrawColor = class'MHMainLook'.static.Tint(RGBA(160, 162, 168, 255));
	C.SetPos(X + W - H * 0.15 - PW, BY);
	C.DrawTextClipped(S);
	BW = W - H * 0.3 - PW - H * 0.15;
	Rect(C, X + H * 0.15, BY + YS / 2 - 2, BW, 4, RGBA(255, 255, 255, 30));
	if ( i < Li.RequirementProgress.Length )
		Rect(C, X + H * 0.15, BY + YS / 2 - 2, BW * FClamp(Li.RequirementProgress[i], 0, 1), 4, RGBA(255, 184, 64, 255));
}

function bool DrawSection(Canvas C, GUISectionBackground SB)
{
	local float X, Y, W, H, XL, YL, P;
	local string Cap;

	if ( !SB.bVisible )
		return true;
	Accent = class'MHMainLook'.static.AccentColor();
	X = SB.ActualLeft();
	Y = SB.ActualTop();
	W = SB.ActualWidth();
	H = SB.ActualHeight();
	if ( SB == ShiftComp )
	{
		X += int(ShiftX * C.ClipX);
		Y -= int(ShiftY * C.ClipY);
		H += int(ShiftY * C.ClipY);
	}
	if ( bSeeThru )
		Rect(C, X, Y, W, H, RGBA(14, 14, 17, GlassSec));
	else
		Rect(C, X, Y, W, H, RGBA(14, 14, 17, 205));
	Frame(C, X, Y, W, H, RGBA(255, 255, 255, 20));
	if ( SB.Caption != "" && !SB.bNoCaption )
	{
		Cap = class'MHMainLook'.static.Upper(SB.Caption);
		// выбор персонажа: подпись — «пакет.модель» (SRPACK.SILVERMANE) — оставляем имя модели
		if ( InStr(Cap, " ") < 0 && InStr(Cap, ".") > 0 )
			while ( InStr(Cap, ".") >= 0 )
				Cap = Mid(Cap, InStr(Cap, ".") + 1);
		C.Font = F(C, "UT2SmallFont");
		C.StrLen(Cap, XL, YL);
		P = YL * 0.6;
		Rect(C, X, Y + P * 0.6, 2, YL + P * 0.4, Accent);
		C.DrawColor = Mix(Accent, RGBA(255, 255, 255, 255), 0.35);
		C.SetPos(X + P, Y + P * 0.8);
		C.DrawTextClipped(Cap);
		Rect(C, X + P, Y + P * 0.8 + YL + P * 0.5, W - P * 2, 1, RGBA(255, 255, 255, 16));
	}
	return true;
}

// Заголовок колонок таблицы: тёмная полоса, подписи заглавными (приглушённо, у колонки сортировки — светлее
// с полосой акцента снизу), тонкие разделители между колонками.
function bool DrawColumns(Canvas C, GUIMultiColumnListHeader Hd)
{
	local float X, Y, W, H, CX, XL, YL;
	local int i;
	local GUIMultiColumnList L;
	local string Cap;

	Accent = class'MHMainLook'.static.AccentColor();
	X = Hd.ActualLeft();
	Y = Hd.ActualTop();
	W = Hd.ActualWidth();
	H = Hd.ActualHeight();
	Rect(C, X, Y, W, H, RGBA(18, 18, 21, 235));
	Rect(C, X, Y + H - 1, W, 1, RGBA(255, 255, 255, 26));
	L = Hd.MyList;
	if ( L == None )
		return true;
	C.Font = F(C, "UT2SmallFont");
	if ( false )
	{
		Cap = class'MHMainLook'.static.Upper(ParamsText);
		if ( UT2K4Browser_PlayersList(L) != None )
			Cap = class'MHMainLook'.static.Upper(PlayersText) $ "   " $ UT2K4Browser_PlayersList(L).Players.Length;
		C.StrLen(Cap, XL, YL);
		Rect(C, X, Y + H * 0.2, 2, H * 0.6, Accent);
		C.DrawColor = Mix(Accent, RGBA(255, 255, 255, 255), 0.35);
		C.SetPos(X + 10, Y + (H - YL) / 2);
		C.DrawTextClipped(Cap);
		return true;
	}
	CX = L.ActualLeft();
	for ( i = 0; i < L.ColumnWidths.Length; i++ )
	{
		if ( i < L.ColumnHeadings.Length )
			Cap = class'MHMainLook'.static.Upper(L.ColumnHeadings[i]);
		else
			Cap = "";
		if ( i > 0 && L.ColumnWidths[i] > 0 )
			Rect(C, CX, Y + H * 0.25, 1, H * 0.5, RGBA(255, 255, 255, 30));
		if ( UT2K4Browser_PlayersList(L) != None )
			PlayerCols(UT2K4Browser_PlayersList(L));
		if ( Cap != "" && L.ColumnWidths[i] > 16 )
		{
			Cap = class'MHSetSkin'.static.FitS(C, Cap, L.ColumnWidths[i] - 12);
			C.StrLen(Cap, XL, YL);
			if ( i == L.SortColumn )
			{
				C.DrawColor = class'MHMainLook'.static.Tint(RGBA(235, 236, 240, 255));
				Rect(C, CX + 6, Y + H - 2, FMin(XL, L.ColumnWidths[i] - 12), 2, Accent);
				C.DrawColor = class'MHMainLook'.static.Tint(RGBA(235, 236, 240, 255));
			}
			else
				C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
			C.SetPos(CX + 8, Y + (H - YL) / 2);
			C.DrawTextClipped(Cap);
		}
		CX += L.ColumnWidths[i];
	}
	return true;
}

// Кнопка: тёмная плашка с рамкой, иконка и текст заглавными; основная — залита акцентом.
function bool DrawButton(Canvas C, GUIButton B, Material I, bool bPri, optional int Tone)
{
	local float X, Y, W, H, S, XL, YL, TX, G;
	local bool bHot, bOff;
	local string Cap;
	local Color TC;

	if ( !B.bVisible )
		return true;
	Accent = class'MHMainLook'.static.AccentColor();
	if ( Tone == 4 )
		return DrawLang(C, B);
	G = int(BtnGap * C.ClipX / 2);
	X = B.ActualLeft() + 2 + G;
	Y = B.ActualTop() + 2;
	W = B.ActualWidth() - 4 - 2 * G;
	H = B.ActualHeight() - 4;
	// золотая (форум Sunrise) и опасная (Отключиться) — рамкой и текстом своего цвета, как в демке
	if ( Tone == 1 )
		TC = RGBA(226, 192, 96, 255);
	else if ( Tone == 2 )
		TC = RGBA(255, 96, 86, 255);
	bHot = B.MenuState == MSAT_Watched || B.MenuState == MSAT_Focused || B.MenuState == MSAT_Pressed;
	bOff = B.MenuState == MSAT_Disabled;
	if ( bPri && !bOff )
	{
		if ( bHot )
			Rect(C, X, Y, W, H, Mix(Accent, RGBA(255, 255, 255, 255), 0.18));
		else
			Rect(C, X, Y, W, H, Accent);
	}
	else if ( Tone == 3 )
	{
		// без рамки (шапка Escape: Discord, донат, сайт): подсветка только под мышью
		if ( bHot && !bOff )
			Rect(C, X, Y, W, H, RGBA(255, 255, 255, 18));
	}
	else
	{
		Rect(C, X, Y, W, H, RGBA(22, 22, 26, 235));
		if ( Tone > 0 && !bOff )
		{
			if ( bHot )
				Rect(C, X, Y, W, H, RGBA(TC.R, TC.G, TC.B, 34));
			Frame(C, X, Y, W, H, RGBA(TC.R, TC.G, TC.B, 150));
		}
		else if ( bHot && !bOff )
			Frame(C, X, Y, W, H, Accent);
		else
			Frame(C, X, Y, W, H, RGBA(255, 255, 255, 34));
	}
	Cap = class'MHMainLook'.static.Upper(B.Caption);
	C.Font = F(C, "UT2SmallFont");
	C.StrLen(Cap, XL, YL);
	S = int(H * 0.45);
	// не влезает с иконкой — без иконки; не влезает и так — обрезаем (Escape: «В ИЗБРАННОЕ», «ИСКЛЮЧЕНИЕ»)
	if ( I != None && S + H * 0.25 + XL > W - 8 )
		I = None;
	if ( XL > W - 8 )
	{
		Cap = class'MHSetSkin'.static.FitS(C, Cap, W - 8);
		C.StrLen(Cap, XL, YL);
	}
	if ( I == None )
		S = 0;
	TX = X + (W - (S + H * 0.25 + XL)) / 2;
	if ( I == None )
		TX = X + (W - XL) / 2;
	if ( bOff )
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(110, 112, 118, 255));
	else if ( (Tone == 1 || Tone == 2) && !bPri )
		C.DrawColor = TC;
	else if ( bPri && Light(Accent) )
		C.DrawColor = RGBA(16, 16, 18, 255);
	else if ( bPri )
		C.DrawColor = RGBA(255, 255, 255, 255);
	else if ( bHot )
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(245, 246, 248, 255));
	else
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(205, 207, 212, 255));
	if ( I != None )
	{
		C.SetPos(TX, Y + (H - S) / 2);
		C.DrawTile(I, S, S, 0, 0, 128, 128);
		TX += S + H * 0.25;
	}
	C.SetPos(TX, Y + (H - YL) / 2);
	C.DrawTextClipped(Cap);
	return true;
}

// Язык Sunrise (кнопка «ENGLISH» / «РУССКИЙ» переключает): переключатель «RU | EN», текущий подсвечен. Кнопка
// предлагает другой язык — значит, текущий противоположный.
function bool DrawLang(Canvas C, GUIButton B)
{
	local float X, Y, W, H, XL, YL, CW;
	local bool bEn, bHot;
	local string Cap;

	X = B.ActualLeft() + 2;
	Y = B.ActualTop() + 2;
	W = B.ActualWidth() - 4;
	H = B.ActualHeight() - 4;
	CW = int(W / 2);
	Cap = class'MHMainLook'.static.Upper(B.Caption);
	bEn = InStr(Cap, "ENGLISH") < 0;
	bHot = B.MenuState == MSAT_Watched || B.MenuState == MSAT_Focused || B.MenuState == MSAT_Pressed;
	Frame(C, X, Y, W, H, RGBA(255, 255, 255, 34));
	if ( bEn )
		Rect(C, X + CW, Y, W - CW, H, RGBA(255, 255, 255, 30));
	else
		Rect(C, X, Y, CW, H, RGBA(255, 255, 255, 30));
	if ( bHot )
		Frame(C, X, Y, W, H, Accent);
	C.Font = F(C, "UT2SmallFont");
	C.StrLen("RU", XL, YL);
	if ( bEn )
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	else
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(245, 246, 248, 255));
	C.SetPos(X + (CW - XL) / 2, Y + (H - YL) / 2);
	C.DrawTextClipped("RU");
	C.StrLen("EN", XL, YL);
	if ( bEn )
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(245, 246, 248, 255));
	else
		C.DrawColor = class'MHMainLook'.static.Tint(RGBA(140, 142, 148, 255));
	C.SetPos(X + CW + (W - CW - XL) / 2, Y + (H - YL) / 2);
	C.DrawTextClipped("EN");
	return true;
}

// Строка списка серверов: подсветка при выборе (полоса акцента слева), имя (цвета сервера сохраняются), карта
// приглушённо, игроки — число и полоска заполненности, волна, пинг — число и три палочки (зелёный/оранжевый/красный).
function DrawServerRow(Canvas C, UT2K4Browser_ServersList Li, int i, float X, float Y, float W, float H, bool bSel)
{
	local float CL, CW, BW, Fill, XL, YL;
	local int k, Cur, MaxP, Ping, Bars;
	local string S;
	local Color PC;

	if ( Li == None || i < 0 || i >= Li.SortData.Length )
		return;
	k = Li.SortData[i].SortItem;
	if ( k < 0 || k >= Li.Servers.Length )
		return;
	Accent = class'MHMainLook'.static.AccentColor();
	C.Style = 5;
	if ( bSel )
	{
		Rect(C, X, Y, W, H, RGBA(255, 255, 255, 18));
		Rect(C, X, Y, 3, H, Accent);
	}
	else if ( i % 2 == 1 )
		Rect(C, X, Y, W, H, RGBA(255, 255, 255, 5));
	Rect(C, X, Y + H - 1, W, 1, RGBA(255, 255, 255, 9));

	// имя — стилем списка: он понимает цветовые коды Sunrise и обрезает по ширине
	Li.GetCellLeftWidth(1, CL, CW);
	Li.Style.DrawText(C, MSAT_Blurry, CL + 4, Y, CW - 8, H, TXTA_Left, Li.Servers[k].ServerName, Li.FontScale);

	Li.GetCellLeftWidth(2, CL, CW);
	Li.Style.DrawText(C, MSAT_Blurry, CL + 4, Y, CW - 8, H, TXTA_Left, Li.Servers[k].MapName, Li.FontScale);
	C.Font = Li.Style.Fonts[int(Li.FontScale) * 5].GetFont(C.SizeX);   // шрифт строк списка (обычное состояние)

	Cur = Li.Servers[k].CurrentPlayers;
	MaxP = Li.Servers[k].MaxPlayers & 255;
	Li.GetCellLeftWidth(3, CL, CW);
	if ( Cur > 0 || MaxP > 0 )
	{
		S = Cur $ "/" $ MaxP;
		if ( Cur >= MaxP && MaxP > 0 )
			PC = RGBA(255, 90, 79, 255);
		else
			PC = class'MHMainLook'.static.Tint(RGBA(225, 227, 232, 255));
		Cell(C, S, CL + 4, Y, H, PC);
		// полоска заполненности справа от числа, как в демке: светлая, почти полный — оранжевая, полный — красная
		C.StrLen("00/00", XL, YL);
		BW = FMin(50, CW - XL - 16);
		Fill = 0;
		if ( MaxP > 0 )
			Fill = FClamp(float(Cur) / float(MaxP), 0, 1);
		if ( Fill >= 1 )
			PC = RGBA(255, 90, 79, 255);
		else if ( Fill >= 0.75 )
			PC = RGBA(255, 150, 50, 255);
		else
			PC = class'MHMainLook'.static.Tint(RGBA(205, 207, 212, 255));
		if ( BW > 10 )
		{
			Rect(C, CL + 10 + XL, Y + H / 2 - 1, BW, 3, RGBA(255, 255, 255, 30));
			Rect(C, CL + 10 + XL, Y + H / 2 - 1, BW * Fill, 3, PC);
		}
	}

	Li.GetCellLeftWidth(4, CL, CW);
	if ( Li.Servers[k].CurrentWave > 0 || Li.Servers[k].FinalWave > 0 )
		Cell(C, Li.Servers[k].CurrentWave $ "/" $ Li.Servers[k].FinalWave, CL + 4, Y, H, class'MHMainLook'.static.Tint(RGBA(225, 227, 232, 255)));

	Li.GetCellLeftWidth(5, CL, CW);
	Ping = Li.Servers[k].Ping;
	Bars = 0;
	if ( Ping >= 9999 )
	{
		S = "...";
		PC = class'MHMainLook'.static.Tint(RGBA(110, 112, 118, 255));
	}
	else
	{
		S = string(Ping);
		// пороги (автор 02.11: 192 — оранжевый, не красный): <100 зелёный, <200 оранжевый, иначе красный
		if ( Ping < 100 )
		{
			Bars = 3;
			PC = RGBA(79, 209, 107, 255);
		}
		else if ( Ping < 200 )
		{
			Bars = 2;
			PC = RGBA(255, 150, 50, 255);
		}
		else
		{
			Bars = 1;
			PC = RGBA(255, 90, 79, 255);
		}
	}
	for ( k = 0; k < 3; k++ )
	{
		if ( k < Bars )
			Rect(C, CL + 4 + k * 5, Y + H / 2 + 6 - (5 + k * 4), 3, 5 + k * 4, PC);
		else
			Rect(C, CL + 4 + k * 5, Y + H / 2 + 6 - (5 + k * 4), 3, 5 + k * 4, RGBA(255, 255, 255, 40));
	}
	Cell(C, S, CL + 24, Y, H, class'MHMainLook'.static.Tint(RGBA(190, 192, 198, 255)));
}

// Текст ячейки по вертикали в центре строки.
function Cell(Canvas C, string S, float X, float Y, float H, Color Col)
{
	local float XL, YL;

	C.StrLen(S, XL, YL);
	C.DrawColor = Col;
	C.SetPos(X, Y + (H - YL) / 2);
	C.DrawTextClipped(S);
}

// Переключатель вместо флажка: дорожка 2:1, правым краем по краю флажка (слева от него пусто — там подпись).
function bool DrawSwitch(Canvas C, GUICheckBoxButton B)
{
	local float X, Y, W, H, S, TW, TH, K;
	local bool bOn, bHot, bOff;

	Accent = class'MHMainLook'.static.AccentColor();
	X = B.ActualLeft();
	Y = B.ActualTop();
	W = B.ActualWidth();
	H = B.ActualHeight();
	S = FMin(W, H);
	TH = int(S * 0.8);
	// The native checkbox is often square. Keep the entire switch inside its
	// hit rectangle; the old 1.9x track extended left into non-clickable space.
	TW = FMin(W, int(TH * 1.9));
	TH = FMin(TH, TW / 1.9);
	X = X + W - TW;
	Y = Y + (H - TH) / 2;
	bOn = B.bChecked;
	bHot = B.MenuState == MSAT_Watched || B.MenuState == MSAT_Focused || B.MenuState == MSAT_Pressed;
	bOff = B.MenuState == MSAT_Disabled;
	// Availability belongs to the original control/server handler. Sunrise also
	// grants radar through skin groups, so a local prestige-only rule is wrong.
	if ( bOn )
	{
		Rect(C, X, Y, TW, TH, RGBA(Accent.R / 4, Accent.G / 4, Accent.B / 4, 255));
		Frame(C, X, Y, TW, TH, Accent);
	}
	else
	{
		Rect(C, X, Y, TW, TH, RGBA(28, 28, 32, 255));
		if ( bHot )
			Frame(C, X, Y, TW, TH, RGBA(255, 255, 255, 90));
		else
			Frame(C, X, Y, TW, TH, RGBA(255, 255, 255, 40));
	}
	K = int(TH * 0.15) + 1;
	if ( bOn )
		Rect(C, X + TW - TH + K, Y + K, TH - 2 * K, TH - 2 * K, Mix(Accent, RGBA(255, 255, 255, 255), 0.3));
	else
		Rect(C, X + K, Y + K, TH - 2 * K, TH - 2 * K, class'MHMainLook'.static.Tint(RGBA(130, 132, 138, 255)));
	if ( bOff )
		Rect(C, X, Y, TW, TH, RGBA(10, 10, 12, 140));
	return true;
}

defaultproperties
{
	GlassDim=75
	GlassWin=205
	GlassSec=140
	Title="KILLING FLOOR"
	TitleSettings="ПАРАМЕТРЫ"
	TitleBrowser="СЕТЕВАЯ ИГРА"
	TitleHost="СОЗДАТЬ ИГРУ"
	TitleSolo="ОДИНОЧНАЯ ИГРА"
	NewsText="Новостей Killing Floor больше нет: сайт Tripwire закрыт.||Новости и правила Sunrise: на форуме killing-floor.ru/forum и в Discord (кнопки в Escape-меню на сервере)."
	Subtitle="Настройки игры"
	HintIdle="Наведите на пункт: здесь будет подсказка"
	SearchHint="Поиск: сервер или карта"
	PlayersText="Игроки"
	WaveText="Волна"
	PingText="Пинг"
	FilterCap="Фильтры"
	ParamsText="Параметры"
	LeftK=0.64
	bKFLayout=true
	SrvCol(0)=0.06
	SrvCol(1)=0.43
	SrvCol(2)=0.19
	SrvCol(3)=0.12
	SrvCol(4)=0.09
	SrvCol(5)=0.11
	BackCap="Назад"
	TitleProfile="ПРОФИЛЬ"
	SubProfile="Персонаж и перк"
	SpectateCap="Наблюдать"
	NoSelText="Выберите сервер в списке"
	WinL=0.06
	WinT=0.03
	WinW=0.88
	WinH=0.94
	HdH=0.07
	FtH=0.065
	WinLeft=0
	WinTop=0
	WinWidth=0.001
	WinHeight=0.001
	bAcceptsInput=false
	bNeverFocus=true
	bTabStop=false
	bVisible=false
}
