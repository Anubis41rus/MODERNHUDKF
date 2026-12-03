// Сторож: невидимое глобальное дополнение. Раз в секунду держит оверлей ModernHUD и самого себя
// в начале списков дополнений, каждого — сразу за пустышкой MHDummy.
// Зачем: при смене карты KF (UGameEngine::NotifyLevelChange) удаляет все дополнения не из
// Engine/KFMod/KFGUI, но после удаления пропускает следующий элемент. Пустышку удалят, нас пропустят.
// Ещё: главное меню (MHMainLook.Apply на каждую новую страницу KFMainMenu) и запоминание последнего сервера.
// С 02.11 сторож запускается рано — из стиля MHStyFooter (MHMainLook.Arm), ещё без игрока: GC задан, ViewportOwner
// берётся у контроллера, когда появится.
class MHKeeper extends Interaction;

var float NextCheck, NextBeat;
var GUIController GC;
var GUIPage LastPage;
var string LastSaved;
var int LastMs;          // системное время прошлого кадра, мс от начала часа (замер подвисаний)
// самопроверка: очередь шагов и таймер
var array<string> TestQ;
var int TestI;
var float TestT;
var bool bTestInit;
var float TestWait;       // сколько ждём шага until:
var string TestAccent0;   // акцент до проверки — вернуть перед сохранением

// Global interactions are processed before local GUI input. Restrict this to
// the left column of the active Sunrise server-settings tab; leave every other
// input event to the game. In particular, do not intercept the prestige button.
function bool KeyEvent(out EInputKey Key, out EInputAction Action, float Delta)
{
	local int i;
	local MHWinLook Look;

	if ( Key != IK_LeftMouse || Action != IST_Press || GC == None || GC.ActivePage == None )
		return false;
	for ( i = 0; i < GC.ActivePage.Controls.Length; i++ )
	{
		Look = MHWinLook(GC.ActivePage.Controls[i]);
		if ( Look != None && Look.HandleServerOptionMouse(GC.MouseX, GC.MouseY) )
			return true;
	}
	return false;
}

event NotifyLevelChange()
{
	GC = None;
	LastPage = None;
	LastSaved = "";
}

function Tick(float DeltaTime)
{
	local InteractionMaster IM;
	local MHOverlay O;

	if ( GC == None && ViewportOwner != None )
		GC = GUIController(ViewportOwner.GUIController);
	if ( ViewportOwner == None && GC != None )
		ViewportOwner = GC.ViewportOwner;
	CheckStall();
	if ( (class'MHMenu'.default.TestShots != "" || (bTestInit && TestI < TestQ.Length)) && GC != None && ViewportOwner != None && ViewportOwner.Actor != None )
		RunTest(DeltaTime);
	// акцент меню: сменили во вкладке «Интерфейс» — сразу перекрасить стили и открытое окно
	if ( GC != None && class'MHAccent'.default.Applied != class'MHAccent'.static.Current() )
		class'MHAccent'.static.ApplyAll(GC);
	// главное меню — каждый кадр: новая страница должна сразу выглядеть по-новому
	if ( GC != None && GC.ActivePage != LastPage )
	{
		Log("ModernHUD: page " $ GC.ActivePage);
		LastPage = GC.ActivePage;
		class'MHAccent'.static.ApplyTree(LastPage);
		if ( KFMainMenu(LastPage) != None )
			class'MHMainLook'.static.Apply(KFMainMenu(LastPage));
		else if ( LobbyMenu(LastPage) != None )
			class'MHLobbyLook'.static.Apply(LobbyMenu(LastPage));
		else if ( GUIBuyMenu(LastPage) != None )
			class'MHShopLook'.static.ApplyShop(GUIBuyMenu(LastPage));   // магазин: свой вид, не как окна с вкладками
		else if ( UT2K4MainPage(LastPage) != None )
			class'MHSettingsLook'.static.Apply(UT2K4MainPage(LastPage));   // Параметры, Сетевая игра, Создать…
		else if ( FloatingWindow(LastPage) != None || KFProfilePage(LastPage) != None )
			class'MHWinLook'.static.ApplyWin(LastPage);   // Escape Sunrise, голосование за карты, профиль Sunrise…
	}

	NextCheck -= DeltaTime;
	NextBeat -= DeltaTime;
	if ( NextCheck > 0 )
		return;
	NextCheck = 1.0;
	if ( GC != None )
	{
		class'MHAccent'.static.ApplyTree(GC.ActivePage);   // новые строки списков, вкладки
		if ( GUIBuyMenu(GC.ActivePage) != None )
			class'MHShopLook'.static.ApplyShop(GUIBuyMenu(GC.ActivePage));
		else if ( UT2K4MainPage(GC.ActivePage) != None && KFMainMenu(GC.ActivePage) == None )
			class'MHSettingsLook'.static.Apply(UT2K4MainPage(GC.ActivePage));   // новые флажки/секции/таблицы
		else if ( FloatingWindow(GC.ActivePage) != None || KFProfilePage(GC.ActivePage) != None )
			class'MHWinLook'.static.ApplyWin(GC.ActivePage);
	}
	if ( ViewportOwner == None || ViewportOwner.InteractionMaster == None || ViewportOwner.Actor == None )
		return;
	IM = ViewportOwner.InteractionMaster;
	RememberServer(ViewportOwner.Actor);

	// оверлей: живёт благодаря ссылке из класса; если его нет — создаём
	O = class'MHOverlay'.default.KeepOverlay;
	if ( O == None )
	{
		O = new class'MHOverlay';
		O.ViewportOwner = ViewportOwner;
		O.Master = IM;
		O.Initialize();
		class'MHOverlay'.default.KeepOverlay = O;
		Log("ModernHUD: overlay created by keeper");
	}

	// локальные: [пустышка, оверлей, ...]
	if ( !( ViewportOwner.LocalInteractions.Length >= 2 && MHDummy(ViewportOwner.LocalInteractions[0]) != None
		&& ViewportOwner.LocalInteractions[1] == O ) )
	{
		ArrangeLocal(O);
		Log("ModernHUD: overlay placed (local)");
	}

	// глобальные: [пустышка, сторож, ...]
	if ( !( IM.GlobalInteractions.Length >= 2 && MHDummy(IM.GlobalInteractions[0]) != None
		&& IM.GlobalInteractions[1] == self ) )
	{
		ArrangeGlobal(IM);
		Log("ModernHUD: keeper placed (global)");
	}

	if ( NextBeat <= 0 )
	{
		NextBeat = 30.0;
		Log("ModernHUD: keeper alive, locals=" $ ViewportOwner.LocalInteractions.Length
			$ " globals=" $ IM.GlobalInteractions.Length);
	}
}

// Самопроверка: открыть окна, переключить вкладки, снять экран (shot), выйти. Шаг — раз в 2 с.
function RunTest(float DT)
{
	local array<string> Parts;
	local int i, k;
	local string S;
	local UT2K4MainPage MP;
	local GUIButton B;

	if ( !bTestInit )
	{
		if ( KFMainMenu(GC.ActivePage) == None )
			return;
		bTestInit = true;
		TestAccent0 = class'MHMenu'.default.Accent;
		Split(class'MHMenu'.default.TestShots, ",", Parts);
		for ( i = 0; i < Parts.Length; i++ )
			TestQ[TestQ.Length] = Parts[i];
		// шаги сразу стираем из ini: если игру закроют/она зависнет посреди проверки, следующий запуск автора
		// не пойдёт сам на сервер (03.11: так и было после прерванного захода)
		class'MHMenu'.default.TestShots = "";
		class'MHMenu'.static.StaticSaveConfig();
		TestQ[TestQ.Length] = "exit";
		TestT = -3.0;   // первая пауза — дать меню прогрузиться
		Log("ModernHUD: test start, steps " $ TestQ.Length);
		return;
	}
	TestT += DT;
	// until:lobby / until:game — ждать (не дольше 5 мин) лобби или своей пешки в бою; шаг не снимается с очереди
	if ( TestI < TestQ.Length && Left(TestQ[TestI], 6) ~= "until:" )
	{
		TestWait += DT;
		S = Mid(TestQ[TestI], 6);
		if ( TestWait > 300 || (S ~= "lobby" && LobbyMenu(GC.ActivePage) != None)
			|| (S ~= "game" && ViewportOwner.Actor.Pawn != None && ViewportOwner.Actor.Pawn.Health > 0) )
		{
			Log("ModernHUD: test" @ TestQ[TestI] @ "done after" @ int(TestWait) @ "s");
			TestI++;
			TestWait = 0;
			TestT = 0;
		}
		return;
	}
	if ( TestT < 2.0 || TestI >= TestQ.Length )
		return;
	TestT = 0;
	S = TestQ[TestI++];
	Log("ModernHUD: test " $ S $ " page " $ GC.ActivePage);
	// cmd:<консольная команда> — вход на сервер (open IP:порт), showmenu (Escape в бою), disconnect
	if ( Left(S, 4) ~= "cmd:" )
		ViewportOwner.Actor.ConsoleCommand(Mid(S, 4));
	// click:<начало подписи> — нажать видимую кнопку активного окна (Меню, Карты, Готов …)
	else if ( Left(S, 6) ~= "click:" )
	{
		B = FindBtn(GC.ActivePage, class'MHMainLook'.static.Upper(Mid(S, 6)));
		Log("ModernHUD: test click" @ B);
		if ( B != None )
			B.OnClick(B);
	}
	else if ( Left(S, 5) ~= "open:" )
		GC.OpenMenu(Mid(S, 5));
	else if ( S ~= "close" )
		GC.CloseMenu(false);
	else if ( Left(S, 4) ~= "tab:" )
	{
		MP = UT2K4MainPage(GC.ActivePage);
		k = int(Mid(S, 4));
		if ( MP != None && MP.c_Tabs != None && k < MP.c_Tabs.TabStack.Length )
			MP.c_Tabs.ActivateTab(MP.c_Tabs.TabStack[k], true);
		else if ( UT2K4PlayerLoginMenu(GC.ActivePage) != None && UT2K4PlayerLoginMenu(GC.ActivePage).c_Main != None
			&& k < UT2K4PlayerLoginMenu(GC.ActivePage).c_Main.TabStack.Length )
			UT2K4PlayerLoginMenu(GC.ActivePage).c_Main.ActivateTab(UT2K4PlayerLoginMenu(GC.ActivePage).c_Main.TabStack[k], true);
	}
	else if ( Left(S, 4) ~= "sel:" )   // выделить строку списка серверов (как один щелчок; на сервер не заходит)
	{
		MP = UT2K4MainPage(GC.ActivePage);
		k = int(Mid(S, 4));
		if ( MP != None && MP.c_Tabs != None && MP.c_Tabs.ActiveTab != None
			&& UT2K4Browser_ServerListPageBase(MP.c_Tabs.ActiveTab.MyPanel) != None
			&& UT2K4Browser_ServerListPageBase(MP.c_Tabs.ActiveTab.MyPanel).li_Server != None )
			UT2K4Browser_ServerListPageBase(MP.c_Tabs.ActiveTab.MyPanel).li_Server.SetIndex(k);
	}
	else if ( Left(S, 7) ~= "accent:" )
		class'MHMenu'.default.Accent = Mid(S, 7);   // без сохранения в ini
	else if ( S ~= "shot" )
		ViewportOwner.Actor.ConsoleCommand("shot");
	else if ( S ~= "exit" )
	{
		class'MHMenu'.default.TestShots = "";
		class'MHMenu'.default.Accent = TestAccent0;
		class'MHMenu'.static.StaticSaveConfig();
		ViewportOwner.Actor.ConsoleCommand("exit");
	}
}

// Видимая кнопка в дереве окна, подпись которой (заглавными) начинается с Cap.
function GUIButton FindBtn(GUIComponent C, string Cap)
{
	local int i;
	local GUIButton B;

	if ( C == None || !C.bVisible )
		return None;
	B = GUIButton(C);
	if ( B != None && B.MenuState != MSAT_Disabled && Left(class'MHMainLook'.static.Upper(B.Caption), Len(Cap)) == Cap )
		return B;
	if ( GUIMultiComponent(C) != None )
		for ( i = 0; i < GUIMultiComponent(C).Controls.Length; i++ )
		{
			B = FindBtn(GUIMultiComponent(C).Controls[i], Cap);
			if ( B != None )
				return B;
		}
	return None;
}

// Подвисание кадра: DeltaTime у движка ограничен, поэтому сверяем системные часы (LevelInfo: Minute,
// Second, Millisecond). Пишет в лог паузы длиннее 300 мс и какая страница меню открыта.
function CheckStall()
{
	local LevelInfo L;
	local int Ms, Gap;

	if ( ViewportOwner == None || ViewportOwner.Actor == None )
		return;
	L = ViewportOwner.Actor.Level;
	Ms = (L.Minute * 60 + L.Second) * 1000 + L.Millisecond;
	Gap = Ms - LastMs;
	if ( Gap < 0 )
		Gap += 3600000;
	if ( GC != None && LastMs != 0 && Gap > 300 && Gap < 600000 )
		Log("ModernHUD: stall " $ Gap $ " ms, before " $ LastPage $ " now " $ GC.ActivePage);
	LastMs = Ms;
}

// Последний сервер для плашки главного меню (MHMenu: LastServerName/Addr/Map в ModernHUD.ini).
function RememberServer(PlayerController PC)
{
	local string A;

	if ( PC.Level.NetMode != NM_Client || PC.GameReplicationInfo == None || PC.GameReplicationInfo.ServerName == "" )
		return;
	A = PC.GetServerNetworkAddress();
	if ( A == "" || (A $ PC.GetURLMap()) == LastSaved )
		return;
	LastSaved = A $ PC.GetURLMap();
	class'MHMenu'.default.LastServerAddr = A;
	class'MHMenu'.default.LastServerName = class'MHMainLook'.static.NoColor(PC.GameReplicationInfo.ServerName);
	class'MHMenu'.default.LastServerMap = PC.GetURLMap();
	class'MHMenu'.static.StaticSaveConfig();
	Log("ModernHUD: last server " $ A);
}

function Interaction MakeDummy(InteractionMaster IM, Player Owner)
{
	local Interaction D;

	D = new class'MHDummy';
	D.ViewportOwner = Owner;
	D.Master = IM;
	return D;
}

function ArrangeLocal(MHOverlay O)
{
	local int i;

	for ( i = ViewportOwner.LocalInteractions.Length - 1; i >= 0; i-- )
		if ( ViewportOwner.LocalInteractions[i] == None || ViewportOwner.LocalInteractions[i] == O
			|| MHDummy(ViewportOwner.LocalInteractions[i]) != None )
			ViewportOwner.LocalInteractions.Remove(i, 1);
	ViewportOwner.LocalInteractions.Insert(0, 2);
	ViewportOwner.LocalInteractions[0] = MakeDummy(ViewportOwner.InteractionMaster, ViewportOwner);
	ViewportOwner.LocalInteractions[1] = O;
}

function ArrangeGlobal(InteractionMaster IM)
{
	local int i;

	for ( i = IM.GlobalInteractions.Length - 1; i >= 0; i-- )
		if ( IM.GlobalInteractions[i] == None || IM.GlobalInteractions[i] == self
			|| MHDummy(IM.GlobalInteractions[i]) != None )
			IM.GlobalInteractions.Remove(i, 1);
	IM.GlobalInteractions.Insert(0, 2);
	IM.GlobalInteractions[0] = MakeDummy(IM, None);
	IM.GlobalInteractions[1] = self;
}

defaultproperties
{
	bVisible=false
	bActive=true
	bRequiresTick=true
}
