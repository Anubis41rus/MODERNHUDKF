// ModernHUD — новый худ поверх худа сервера (Sunrise HZD и любой KF1).
// Данные берём те же, что посчитал худ сервера (значения его виджетов).
// Отрисовка скрывается только на текущий кадр. Поля Sunrise читаем по имени, чтобы пакет
// не зависел от версии Masters.u — она меняется каждые несколько дней.
// Раскладка задана в пикселях экрана 1360x768 и масштабируется по высоте (S).
class MHOverlay extends Interaction
	config(ModernHUD);

#exec TEXTURE IMPORT NAME=MHPanel FILE=Textures\MHPanel.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHPanelEdge FILE=Textures\MHPanelEdge.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHWheel FILE=Textures\MHWheel.tga MIPS=OFF ALPHA=1 DXT=5 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoSpeed FILE=Textures\IcoSpeed.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHSheen FILE=Textures\MHSheen.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHWhite FILE=Textures\MHWhite.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHEcg FILE=Textures\MHEcg.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHRing FILE=Textures\MHRing.tga MIPS=OFF ALPHA=1 DXT=5 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHArc FILE=Textures\MHArc.tga MIPS=OFF ALPHA=1 DXT=5 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=MHDisc FILE=Textures\MHDisc.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoHealth FILE=Textures\IcoHealth.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoArmor FILE=Textures\IcoArmor.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoWeight FILE=Textures\IcoWeight.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoClip FILE=Textures\IcoClip.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoGrenade FILE=Textures\IcoGrenade.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoCash FILE=Textures\IcoCash.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoBullet FILE=Textures\IcoBullet.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoFlashOn FILE=Textures\IcoFlashOn.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoFlashOff FILE=Textures\IcoFlashOff.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoBolt FILE=Textures\IcoBolt.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoSyringe FILE=Textures\IcoSyringe.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoFlame FILE=Textures\IcoFlame.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoRocket FILE=Textures\IcoRocket.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoArrowhead FILE=Textures\IcoArrowhead.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoZedTime FILE=Textures\IcoZedTime.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoDecap FILE=Textures\IcoDecap.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoInvisTime FILE=Textures\IcoInvisTime.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoInvisCharges FILE=Textures\IcoInvisCharges.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoMedkit FILE=Textures\IcoMedkit.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoAmmobox FILE=Textures\IcoAmmobox.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoM79 FILE=Textures\IcoM79.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoSaw FILE=Textures\IcoSaw.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoBullets FILE=Textures\IcoBullets.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoPipebomb FILE=Textures\IcoPipebomb.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoPoison FILE=Textures\IcoPoison.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoFreeze FILE=Textures\IcoFreeze.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoFlameTank FILE=Textures\IcoFlameTank.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface

#exec TEXTURE IMPORT NAME=IcoInvisCooldown FILE=Textures\IcoInvisCooldown.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoShell FILE=Textures\IcoShell.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoHusk FILE=Textures\IcoHusk.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoZED FILE=Textures\IcoZED.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface
#exec TEXTURE IMPORT NAME=IcoFirebomb FILE=Textures\IcoFirebomb.tga MIPS=OFF ALPHA=1 LODSET=LODSET_Interface

var config bool bEnabled;          // modernhud в консоли переключает
var config bool bHideServerHUD;    // прятать старые элементы худа сервера
var config byte PanelAlpha;        // непрозрачность панелей 0..255

// Оружие Sunrise, у которого бокс сварщика = телепорт (JumpIronTime, откат 4,5 с)
var config array<string> TeleportWeapons;
// ... а у этих — откат спецудара
var config array<string> SpecialWeapons;

// Названия перков, если у класса пустой VeterancyName: "часть имени класса=Название"
var config array<string> PerkNames;
// База имени текстуры перка в Masters_perk_T: "часть имени класса=База"
var config array<string> PerkTex;
var array<string> PerkColors;     // цвет ступени 0..9 в имени текстуры
var color ArrowColor;               // цвет 3D-стрелки к магазину (debuggarrow1 перекрашен: hue 182, sat 0.55)
var color AccentColor, TextColor, MutedColor, HPColor, ArmorColor, CashColor, WarnColor, PanelColor, EdgeColor;
var color OverColor;     // здоровье выше максимума (перелечка)
var color PanelBase;    // стекло без акцента (ApplyAccent добавляет оттенок)
var color XPNumColor;   // число множителя XP
var string ArrowFor;    // акцент, для которого загружена ArrowMat
var Material ArrowMat;  // текстура 3D-стрелки магазина цвета акцента
var localized string ShopText, WaveText, ZedsText, UntilWaveText, TalkingText, TeleportText, SpecialText;
var localized string TraderText, StimText, YouText, StimWeakText, StimCDText, LevelText, XPText;
var localized string XPTotalText, XPBaseText, XPPrestigeText, XPWeaponText, XPWaveText;
var localized string KilledText;

// Лента убийств: SRMessageKills (SunriseHUD.u) кладёт в HUD.LocalMessages строку «Ник +Зед xN»
// с цветом серии. Читаем её через ModernHUDSR.MHSRReader и стираем у сервера.
struct FeedLine
{
	var string Who, Zed;
	var int Count;
	var color Col;
	var float EndTime;
	var PlayerReplicationInfo PRI;
	var Object Obj;
};
var array<FeedLine> Feed;
struct ToastLine
{
	var string Text;
	var color Col;
	var float EndTime;
};
var array<ToastLine> Toasts;
var class<LocalMessage> TurretMsg;
var HudBase.SpriteWidget PoisonW, FreezeW, FireBombW;   // виджеты только Sunrise (копия по имени)
var string VoteLeftText, SecText;
var config array<string> ToastMessages;   // классы сообщений сервера -> уведомления
var class<MHMsgReader> Reader;
var bool bReaderTried;
var array<string> SeenMsgClasses;   // в лог — один раз на класс сообщения
var config int FeedMax;             // строк в ленте
var config float FeedTime;          // секунд на строку (если сервер не дал своё)
// Колесо выбора оружия; при выключении остаётся штатная полоса сервера.
var config bool bWheel;
// сообщения сервера, которые не показываем совсем (режим огня РГ-6 — он уже в имени оружия)
var config array<string> SilentMessages;
var float ModeFlashEnd;             // подсветка имени оружия после смены режима
var float EcgPhase, EcgT;
var config bool bHideByFlag;        // legacy config key; suppression is always frame-local now
var bool bFlagHidden;               // в этом кадре DrawHUD сервера пропущен — нужное вызываем сами (ServerPass)
var name FlagPawnName, FlagPawnMap;
var bool SavedPawnHide;
var HUDKillingFloor PresentationHUD;
var MHVisionPass VisionPass;
var HUDKillingFloor WarningHUD;
var array<HudOverlay> DeferredWarnings;
var array<int> WarningIndices;
var int SavedHUDAlpha;
var float SavedPortraitX, SavedConsoleX, SavedConsoleY;
var LevelInfo ObservedLevel;
var Actor ArrowOwner;
var array<Material> SavedArrowSkins;
var HUDKillingFloor ScoreFlagHUD;
var bool bScoreFlagHidden;
var MHScoreLook ScoreLook;
var KFGameReplicationInfo SavedGRI;  // KFGRI худа, обнулённый на время его отрисовки (наблюдатель)                  // кому поставили bHideRegularHUD (снять при смене пешки)           // пульс: сдвиг кардиограммы (в ударах) и время прошлого кадра
var int KillsSeen;                  // диагностика ленты: сколько убийств поймано на карте

// «Damage/Healing/Welding: +N» Sunrise (SunriseBase.SMHandler_HUD_ShowStats): читаем через
// ModernHUDSB.MHSBReader: каждый кадр забираем прибавку и обнуляем суммы сервера — копим сами
var class<MHStatsReader> StatsReader;
var class<MHHealthReader> HealthReader;
var bool bHealthReaderTried;
var bool bStatsTried;
var Object StatsHdl;
var string StatsPath;
var localized string StatNames[4];
var color StatColors[4];
var int StatSum[4];
var float StatTime[4], StatDelay[4];
var localized string SpottedText, StaminaText;
// уведомления о новом уровне/престиже по-русски (сервер шлёт «Ник has earned Перк level N!»)
var localized string ToastLevelText, ToastPrestigeText, ToastYouText;
// выносливость: пропадает, если перк сменили, а значение с тех пор не менялось (сервер его не обновляет)
var float StamLast;
var class<KFVeterancyTypes> StamPerk;
// меню голосовых команд (V): у KFConsole сдвигаем за экран (SMOriginY), рисуем своё по его данным
var float SavedSMOriginY;
var bool bSMHidden;
var localized string VoiceMoreText;
var array<string> StimLogged;       // ники, по которым строка суперсшприца уже записана в лог

// второй проход панели: Text/Rect/Icon/Panel только считают размер, ничего не рисуют
var bool bMeasure;

// строки подробного множителя опыта (FillXP): база, престиж, оружие, волна
var string XPL[5], XPV[5];
var byte XPZero[5];          // 1 — надбавка нулевая (bool-массивы ucc не разрешает)
var int XPN;

// Перк: таблица DrawPerkInfo класса перка Sunrise (иконка, звезда, цвет на каждые 5 уровней).
// Читаем командой «get <класс> DrawPerkInfo», как SEVeterancyCore.PreDrawPerk.
var class<KFVeterancyTypes> CachedVet;
var class<KFVeterancyTypes> ProgressVet;
var int ProgressLevel, ProgressPrestige;
var bool bPerkLoadPending;
var float NextPerkLoad;
var byte PerkLoadAttempts;
var int PerkLoadLevel;
var localized string AbilityAltText, AbilitySprintText, AbilityFatalityText, PawnPyramidText, PawnTyrantText;
var Material PerkIcon[10], PerkStar[10];
var color PerkTint[10];
var int PerkTiers;

var float FeedTop;                  // верх свободного места слева: под полосой магазина
var float NextIconFix;              // раз в секунду: иконки оружия без HudImage
var class<DamageType> AmmoFireDamage, AmmoPoisonDamage, AmmoFreezeDamage;
var bool bAmmoTypesTried;
var bool bLoggedCanvas;
// Голос — отдельно от PortraitPRI, который KF также использует для текстового чата.
var PlayerReplicationInfo ActiveTalker;
var float ActiveTalkerUntil;

// Reusable sector materials; geometry changes only when inventory count changes.
var TexRotator WheelFill[32], WheelEdge[32], WheelArc[32], WheelMark[32];
var Texture WheelCentre;
var int WheelArtCount;
var float WheelHot[32], WheelLastTime;
// Names are value keys for animation only. A sold/destroyed weapon must not be
// retained here: UE2 object comparison dereferences it even for a != check.
var name WheelItemName[32];

var float S;                        // масштаб: высота экрана / 768
var float WaveMaxSeen;              // максимум зедов в текущей волне (для доли в кольце)
var int LastWave;
var float BreakTotal;               // длина паузы между волнами (для кольца-таймера)
var float NextHideTime;
var HUDKillingFloor LastHUD;        // сбрасывается при смене карты
var int RenderCalls;                // для mhud: сколько раз вызывалась отрисовка
var string StopReason;               // ... и на какой проверке остановилась
var bool bLoggedDraw;               // одна запись в лог при первом кадре
var string LoggedReason;             // в лог — только смена причины
var config bool bDebug;              // жёлтая строка диагностики слева
// Ссылки из объекта-по-умолчанию класса: класс живёт весь сеанс, поэтому сборщик мусора
// при смене карты не удалит худ и сторожа, даже если их уберут из списков дополнений.
var MHOverlay KeepOverlay;
var Interaction KeepKeeper;

// Подключить оверлей к игроку (один раз за сессию). Вызывает MHMainMenu при открытии меню.
static function Install(PlayerController PC)
{
	local int i;
	local InteractionMaster IM;
	local Interaction K;

	if ( PC == None || PC.Player == None || PC.Player.InteractionMaster == None )
	{
		Log("ModernHUD: install skipped, no player yet");
		return;
	}
	IM = PC.Player.InteractionMaster;
	// сторож (глобальный, живёт весь сеанс): возвращает оверлей, если тот пропал после смены карты
	for ( i = 0; i < IM.GlobalInteractions.Length; i++ )
		if ( MHKeeper(IM.GlobalInteractions[i]) != None )
			K = IM.GlobalInteractions[i];
	if ( K == None )
	{
		K = IM.AddInteraction("ModernHUD.MHKeeper");
		if ( K != None )
		{
			K.ViewportOwner = PC.Player;
			default.KeepKeeper = K;
			Log("ModernHUD: keeper added");
		}
	}
	for ( i = 0; i < PC.Player.LocalInteractions.Length; i++ )
		if ( MHOverlay(PC.Player.LocalInteractions[i]) != None )
			return;
	// привязка к игроку: консольные команды (mhud) доходят только до локальных
	default.KeepOverlay = MHOverlay(IM.AddInteraction("ModernHUD.MHOverlay", PC.Player));
	if ( default.KeepOverlay != None )
		Log("ModernHUD: overlay added (local)");
	else
		Log("ModernHUD: overlay NOT added");
}

// Консоль: mhud — включить/выключить новый худ (сохраняется в ModernHUD.ini)
exec function MHud()
{
	default.bEnabled = !default.bEnabled;
	StaticSaveConfig();
	if ( ViewportOwner != None && ViewportOwner.Actor != None )
	{
		if ( default.bEnabled )
			ViewportOwner.Actor.ClientMessage("ModernHUD: ON  (frames:" @ RenderCalls $ ", stop:" @ StopReason $ ")");
		else
			ViewportOwner.Actor.ClientMessage("ModernHUD: OFF (frames:" @ RenderCalls $ ", stop:" @ StopReason $ ")");
	}
}

event NotifyLevelChange()
{
	local int i;

	RestoreScoreFlag();
	RestoreFrameState();
	FinishWarnings();
	if ( VisionPass != None && !VisionPass.bDeleteMe )
		VisionPass.Destroy();
	VisionPass = None;
	RestoreArrow();
	RestoreVoiceMenu();
	ObservedLevel = None;
	bFlagHidden = false;
	HealthReader = None;
	bHealthReaderTried = false;
	StatsReader = None;
	TurretMsg = None;
	SeenMsgClasses.Length = 0;
	NextHideTime = 0;
	NextIconFix = 0;
	LastWave = -1;
	ModeFlashEnd = 0;
	if ( ScoreLook != None )
		ScoreLook.Restore();
	ScoreLook = None;
	Log("ModernHUD: level change, frames=" $ RenderCalls $ " stop=" $ StopReason);
	LastHUD = None;
	SavedGRI = None;
	StatsHdl = None;
	// The overlay persists between maps; reset wheel animation keys for the new map.
	ClearWheelArt();
	WheelCentre = None;
	PerkTiers = 0;
	CachedVet = None;
	PerkLoadLevel = -1;
	NextPerkLoad = 0;
	PerkLoadAttempts = 0;
	ProgressVet = None;
	bPerkLoadPending = false;
	WaveMaxSeen = 0;
	BreakTotal = 0;
	AmmoFireDamage = None;
	AmmoPoisonDamage = None;
	AmmoFreezeDamage = None;
	bAmmoTypesTried = false;
	bLoggedCanvas = false;
	Feed.Length = 0;
	Toasts.Length = 0;
	bReaderTried = false;
	Reader = None;
	bStatsTried = false;
	StatsHdl = None;
	StatsPath = "";
	KillsSeen = 0;
	for ( i = 0; i < 4; i++ )
	{
		StatSum[i] = 0;
		StatTime[i] = 0;
		StatDelay[i] = 0;
	}
	StamPerk = None;
	ActiveTalker = None;
	ActiveTalkerUntil = 0;
}

// До отрисовки худа сервера: его текст (круг волны, имя оружия) рисуется с этой альфой
function PreRender(Canvas C)
{
	RestoreScoreFlag();
	RestoreFrameState();
	FinishWarnings(); // Recover a detached overlay if the preceding frame was interrupted.
	bFlagHidden = false;
	SyncHUD();
	if ( !default.bEnabled || !bHideServerHUD || LastHUD == None )
		return;
	if ( NativeScreen(LastHUD) )
	{
		if ( ShowDefeatWave(LastHUD) )
			HideNativeWave(LastHUD);
		return;
	}
	HideServerHUD(LastHUD);
	if ( C.SizeY > 0 && LastHUD.HudCanvasScale > 0 )
	{
		LastHUD.ConsoleMessagePosY = (C.SizeY * (1 - 130.0 / 768.0) - (1 - LastHUD.HudCanvasScale) / 2 * C.SizeY)
			/ (LastHUD.HudCanvasScale * C.SizeY);
		LastHUD.ConsoleMessagePosX = FMax(0, C.SizeY * 16.0 / 768.0 - (1 - LastHUD.HudCanvasScale) / 2 * C.SizeX)
			/ (LastHUD.HudCanvasScale * C.SizeX);
	}
	HideByFlag(LastHUD);
	if ( bFlagHidden )
	{
		if ( !LastHUD.bShowScoreBoard )
			DeferWarnings(LastHUD);
		// Draw the native screen effects before the server overlays, including SlotsMachine.
		VisionPass.HealthReader = HealthReader;
		LastHUD.Overlays.Insert(0, 1);
		LastHUD.Overlays[0] = VisionPass;
	}
	if ( LastHUD.bShowScoreBoard )
	{
		ScoreFlagHUD = LastHUD;
		bScoreFlagHidden = true;
		LastHUD.bShowScoreBoard = false;
	}
	CaptureKills(LastHUD);
	PollStats();
}

// прибавки «урон/лечение/сварка/опыт» с прошлого кадра: значение сервера -> своя сумма, сервер обнуляем.
// Своя строка гаснет через Delay сервера после последней прибавки, новая прибавка после этого — с нуля.
function PollStats()
{
	local int i, k;
	local string V;
	local float Now;
	local bool bAny;

	if ( StatsReader == None || StatsHdl == None )
		return;
	Now = ViewportOwner.Actor.Level.TimeSeconds;
	for ( i = 0; i < 4; i++ )
	{
		V = StatsReader.static.TakeValue(StatsHdl, i);
		if ( V == "" )
			continue;
		bAny = true;
		// В«1.234.567В» -> 1234567
		k = InStr(V, ".");
		while ( k >= 0 )
		{
			V = Left(V, k) $ Mid(V, k + 1);
			k = InStr(V, ".");
		}
		if ( Now > StatTime[i] + StatDelay[i] )
			StatSum[i] = 0;
		StatSum[i] += int(V);
		StatTime[i] = Now;
		StatDelay[i] = StatsReader.static.GetDelay(StatsHdl, i);
		if ( StatDelay[i] <= 0 )
			StatDelay[i] = 3.0;
	}
	if ( bAny )
		StatsReader.static.Reset(StatsHdl);
}

// ---------- лента убийств ----------

function CaptureKills(HUDKillingFloor H)
{
	local int i;
	local string Cls, T;
	local color Col;
	local float Life, SourceEnd, Now;
	local PlayerReplicationInfo PRI;
	local Object Obj;
	local class<LocalMessage> MC;

	if ( Reader == None )
	{
		if ( bReaderTried || !H.IsA('SRHUDBase') )
			return;
		bReaderTried = true;
		Reader = class<MHMsgReader>(DynamicLoadObject("ModernHUDSR.MHSRReader", class'Class', true));
		Log("ModernHUD: message reader" @ Reader);
		if ( Reader == None )
			return;
		// турели Sunrise: все сообщения — наследники SRMessageTurrets
		TurretMsg = class<LocalMessage>(DynamicLoadObject("SunriseHUD.SRMessageTurrets", class'Class', true));
	}
	Now = ViewportOwner.Actor.Level.TimeSeconds;
	for ( i = 0; i < 8; i++ )
	{
		if ( !Reader.static.Read(H, i, MC, T, Col, Life, PRI, Obj, SourceEnd) || T == "" || MC == None )
			continue;
		Cls = string(MC.Name);
		if ( !HasSeenMessage(Cls) )
		{
			SeenMsgClasses[SeenMsgClasses.Length] = Cls;
			Log("ModernHUD: msg class=" $ Cls $ " text=" $ T);
		}
		if ( Cls ~= "SRMessageKills" )
		{
			if ( SourceEnd <= Now )
			{
				Reader.static.Blank(H, i);
				continue;
			}
			AddKill(T, Col, FMax(SourceEnd, Now + FeedTime), PRI, Obj);
			Reader.static.Blank(H, i);
			KillsSeen++;
			if ( KillsSeen <= 3 )
				Log("ModernHUD: kill" @ KillsSeen @ "'" $ T $ "' life=" $ Life @ "feed=" $ Feed.Length);
		}
		else if ( IsToastMessage(Cls) || ( TurretMsg != None && ClassIsChildOf(MC, TurretMsg) ) )
		{
			AddToast(T, Col, ViewportOwner.Actor.Level.TimeSeconds + FClamp(Life, 3, 8));
			Reader.static.Blank(H, i);
		}
		else if ( IsSilentMessage(Cls) )
		{
			// смена режима огня: в центре не пишем, имя оружия на панели коротко подсвечивается
			ModeFlashEnd = ViewportOwner.Actor.Level.TimeSeconds + 1.5;
			Reader.static.Blank(H, i);
		}
	}
}

// Обработчик «Damage/Healing/Welding/XP +N» Sunrise. Поле HandlerShowStats объявлено в Masters,
// поэтому берём объект по имени: GetPropertyText даёт «Класс'Пакет.Объект'».
function UpdateStatsHdl(HUDKillingFloor H)
{
	local string Path;
	local int i;

	if ( StatsReader == None )
	{
		if ( bStatsTried || !H.IsA('SRHUDBase') )
			return;
		bStatsTried = true;
		StatsReader = class<MHStatsReader>(DynamicLoadObject("ModernHUDSB.MHSBReader", class'Class', true));
		Log("ModernHUD: stats reader" @ StatsReader);
		if ( StatsReader == None )
			return;
	}
	Path = H.GetPropertyText("HandlerShowStats");
	if ( Path == StatsPath )
		return;
	StatsPath = Path;
	StatsHdl = None;
	i = InStr(Path, "'");
	if ( i >= 0 )
	{
		Path = Mid(Path, i + 1);
		i = InStr(Path, "'");
		if ( i > 0 )
			Path = Left(Path, i);
		StatsHdl = DynamicLoadObject(Path, class'Object', true);
	}
	Log("ModernHUD: stats handler" @ StatsPath @ "->" @ StatsHdl);
}

// Верх по центру, в ряд: плашки «урон / лечение / сварка / опыт +N» вместо текста Sunrise.
// Суммы копит PollStats. PY — под уведомлениями об уровнях (они сверху).
function DrawStats(Canvas C, HUDKillingFloor H, float PY)
{
	local int i, n, Idx[4];
	local float Now, A[4], W[4], Total, PX;
	local color Col;

	Now = ViewportOwner.Actor.Level.TimeSeconds;
	for ( i = 0; i < 4; i++ )
	{
		if ( StatSum[i] <= 0 || StatTime[i] + StatDelay[i] <= Now )
			continue;
		Idx[n] = i;
		A[n] = FClamp((StatTime[i] + StatDelay[i] - Now) / 0.6, 0, 1);
		W[n] = X(22) + TextW(C, H, StatNames[i], 8, 0.85) + X(8) + TextW(C, H, "+" $ FormatNum(StatSum[i]), 5, 1.0) + X(12);
		Total += W[n];
		n++;
	}
	if ( n == 0 )
		return;
	Total += (n - 1) * X(8);
	PX = C.ClipX / 2 - Total / 2;
	for ( i = 0; i < n; i++ )
	{
		Panel(C, PX, PY, W[i], X(30), A[i]);
		Col = StatColors[Idx[i]];
		Col.A = byte(Max(1, 255 * A[i]));
		Rect(C, PX, PY + X(7), X(3), X(16), Col);
		Text(C, StatNames[Idx[i]], PX + X(14), PY + X(10), H.LoadFont(8), 0.85,
			MakeColor(MutedColor.R, MutedColor.G, MutedColor.B, byte(Max(1, 255 * A[i]))));
		Text(C, "+" $ FormatNum(StatSum[Idx[i]]), PX + W[i] - X(12), PY + X(3), H.LoadFont(5), 1.0, Col, 2);
		PX += W[i] + X(8);
	}
}

// 12345 -> В«12 345В»
function string FormatNum(int V)
{
	local string R, T;

	T = string(V);
	while ( Len(T) > 3 )
	{
		R = " " $ Right(T, 3) $ R;
		T = Left(T, Len(T) - 3);
	}
	return T $ R;
}

// ---------- уведомления по центру сверху ----------

function float CenterNoticeTop(Canvas C, HUDKillingFloor H)
{
	local int i;
	local HudOverlay O;
	local float Top, IconScale;

	Top = X(8);
	if ( H.PlayerOwner == None || H.PlayerOwner.IsSpectating() )
		return Top;
	for ( i = 0; i < H.Overlays.Length; i++ )
	{
		O = H.Overlays[i];
		if ( O == None || O.bDeleteMe || !O.IsA('SlotsMachine') || !PropBool(O, "bDrawCards") )
			continue;
		IconScale = float(Prop(O, "IconScaling"));
		// SlotsMachine.DrawCards uses a centered 0.11-height card with aspect 1:1.3.
		// Use the fully visible height while the cards slide in or out.
		if ( IconScale > 0 )
			Top = FMax(Top, C.ClipY * (0.001 + 0.11 * IconScale * 1.3) + X(8));
	}
	return Top;
}

function AddToast(string T, color Col, float EndTime)
{
	local int i, k, Idx;

	T = ToastRu(T);
	// полоска: престиж — фиолетовая, новый уровень — цвет ступени этого уровня (как цифра уровня
	// в карточке перка), остальное — цвет сервера (у него уровни то зелёные, то фиолетовые)
	k = InStr(T, ", " $ ToastPrestigeText $ " ");
	if ( k < 0 )
		k = InStr(T, ": " $ ToastPrestigeText $ " ");
	if ( k >= 0 )
		Col = MakeColor(180, 110, 255, 255);
	else
	{
		k = InStr(T, ToastLevelText $ " ");
		if ( k >= 0 )
		{
			PerkTier(int(Mid(T, k + Len(ToastLevelText) + 1)), false, Idx);
			Col = TierColor(Idx);
		}
	}
	for ( i = 0; i < Toasts.Length; i++ )
		if ( Toasts[i].Text == T )
		{
			Toasts[i].EndTime = EndTime;
			return;
		}
	if ( Toasts.Length >= 4 )
		Toasts.Remove(0, 1);
	i = Toasts.Length;
	Toasts.Length = i + 1;
	Toasts[i].Text = T;
	Toasts[i].Col = Col;
	Toasts[i].EndTime = EndTime;
}

// «Ник has earned Перк level N!» -> «Ник: Перк, уровень N», «... prestige level N!» -> «..., престиж N»,
// «You have qualified for Перк level N!» -> «Новый уровень: Перк N». Остальное как есть.
function string ToastRu(string T)
{
	local int k;
	local string Who, Rest, Num, What;

	// голосование за карту (KFVoteTimeMessage): «30 seconds left...»
	k = InStr(T, " seconds left");
	if ( k > 0 && int(Left(T, k)) > 0 )
		return VoteLeftText @ int(Left(T, k)) @ SecText;
	k = InStr(T, " has earned ");
	if ( k > 0 )
	{
		Who = Left(T, k);
		Rest = Mid(T, k + 12);
	}
	else if ( Left(T, 23) ~= "You have qualified for " )
	{
		Who = ToastYouText;
		Rest = Mid(T, 23);
	}
	else
		return T;
	What = ToastLevelText;
	k = InStr(Rest, " prestige level ");
	if ( k >= 0 )
	{
		What = ToastPrestigeText;
		Num = Mid(Rest, k + 16);
	}
	else
	{
		k = InStr(Rest, " level ");
		if ( k < 0 )
			return T;
		Num = Mid(Rest, k + 7);
	}
	Rest = Left(Rest, k);
	if ( Right(Num, 1) == "!" )
		Num = Left(Num, Len(Num) - 1);
	while ( Left(Rest, 1) == " " )
		Rest = Mid(Rest, 1);
	if ( Rest == "" )
		return Who $ ":" @ What @ Num;
	return Who $ ":" @ Rest $ "," @ What @ Num;
}

// самый верх по центру (у сервера — почти середина экрана), новые сверху, под ними плашки наград:
// компактное стекло, полоска цвета сервера, светлый текст. Возвращает низ стопки.
function float DrawToasts(Canvas C, HUDKillingFloor H, float PY)
{
	local int i;
	local float Now, A, W;
	local color Col, Txt;

	Now = ViewportOwner.Actor.Level.TimeSeconds;
	for ( i = Toasts.Length - 1; i >= 0; i-- )
		if ( Toasts[i].EndTime < Now )
			Toasts.Remove(i, 1);
	for ( i = Toasts.Length - 1; i >= 0; i-- )
	{
		A = FClamp((Toasts[i].EndTime - Now) / 0.6, 0, 1);
		W = TextW(C, H, Toasts[i].Text, 7, 0.95) + X(30);
		Panel(C, C.ClipX / 2 - W / 2, PY, W, X(22), A);
		Col = Toasts[i].Col;
		if ( int(Col.R) + int(Col.G) + int(Col.B) < 150 )   // тёмный цвет сервера не читается на стекле
			Col = AccentColor;
		Col.A = byte(255 * A);
		Rect(C, C.ClipX / 2 - W / 2, PY + X(5), X(3), X(12), Col);
		Txt = TextColor;
		Txt.A = byte(255 * A);
		Text(C, Toasts[i].Text, C.ClipX / 2, PY + X(4), H.LoadFont(7), 0.95, Txt, 1);
		PY += X(25);
	}
	return PY;
}

// «Ник +Зед x15» -> Ник, Зед, 15. Повтор той же серии (тот же игрок и зед) обновляет строку.
function AddKill(string T, color Col, float EndTime, PlayerReplicationInfo PRI, Object Obj)
{
	local int i, k, n;
	local float Now;
	local string Who, Zed, Tail;

	Now = ViewportOwner.Actor.Level.TimeSeconds;
	// Expired display rows cannot be revived by a late incoming message.
	for ( i = Feed.Length - 1; i >= 0; i-- )
		if ( Feed[i].EndTime <= Now )
			Feed.Remove(i, 1);
	k = InStr(T, "+");
	if ( k >= 0 )
	{
		Who = Left(T, k);
		if ( Right(Who, 1) == " " )
			Who = Left(Who, Len(Who) - 1);
		Zed = Mid(T, k + 1);
	}
	else
		Zed = T;
	n = 1;
	// последний « x<число>»
	Tail = Zed;
	k = InStr(Tail, " x");
	while ( k >= 0 )
	{
		if ( int(Mid(Tail, k + 2)) > 0 && InStr(Mid(Tail, k + 2), " ") < 0 )
		{
			n = int(Mid(Tail, k + 2));
			Zed = Left(Zed, Len(Zed) - (Len(Tail) - k));
			break;
		}
		Tail = Mid(Tail, k + 2);
		k = InStr(Tail, " x");
	}
	// свои убийства сервер присылает без игрока (RelatedPRI = none, текст «+Зед»)
	if ( PRI == None )
		PRI = ViewportOwner.Actor.PlayerReplicationInfo;
	if ( Who == "" && PRI != None )
		Who = PRI.PlayerName;
	// Sunrise owns the series count. Blank removes only text and preserves Switch;
	// the longer display lifetime must never extend or accumulate a server series.
	for ( i = 0; i < Feed.Length; i++ )
		if ( Feed[i].PRI == PRI && Feed[i].Obj == Obj )
		{
			Feed[i].Count = n;
			Feed[i].Col = KillColor(n);
			Feed[i].EndTime = EndTime;
			return;
		}
	if ( Feed.Length >= Max(1, FeedMax) )
		Feed.Remove(0, 1);
	i = Feed.Length;
	Feed.Length = i + 1;
	Feed[i].Who = Who;
	Feed[i].Zed = Zed;
	Feed[i].Count = n;
	Feed[i].Col = KillColor(n);
	Feed[i].EndTime = EndTime;
	Feed[i].PRI = PRI;
	Feed[i].Obj = Obj;
}

// цвет серии как SRMessageKills.GetColor(Switch), Switch = N-1: зелёный -> жёлтый -> красный
function color KillColor(int N)
{
	local int Sw;
	local color Col;

	Sw = N - 1;
	Col.A = 255;
	if ( Sw < 10 )
	{
		Col.G = Clamp(500 - Sw * 50, 0, 255);
		Col.R = Clamp(Sw * 50, 0, 255);
	}
	else
		Col.R = Max(505 - Sw * 25, 150);
	return Col;
}

// Строка: полоска цвета серии | ник (свой — золотом) «убил» зед (цвет серии) [x15]
function float DrawFeed(Canvas C, HUDKillingFloor H, float PY)
{
	local int i;
	local float Now, A, X0, X1, W, WWho, WK, WZed, WCnt, RowH, Y;
	local color Col, NameCol, Muted;
	local string Cnt;
	local int Idx;

	Now = ViewportOwner.Actor.Level.TimeSeconds;
	for ( i = Feed.Length - 1; i >= 0; i-- )
		if ( Feed[i].EndTime < Now )
			Feed.Remove(i, 1);
	RowH = X(26);
	X0 = X(8);
	for ( i = 0; i < Feed.Length; i++ )
	{
		Y = PY + i * RowH;
		A = FClamp((Feed[i].EndTime - Now) / 0.6, 0, 1);
		Cnt = "";
		if ( Feed[i].Count > 1 )
			Cnt = "x" $ Feed[i].Count;
		WWho = TextW(C, H, Feed[i].Who, 6, 1.0);
		WK = TextW(C, H, KilledText, 7, 0.9);
		WZed = TextW(C, H, Feed[i].Zed, 6, 1.0);
		WCnt = TextW(C, H, Cnt, 6, 1.0);
		W = X(18) + WZed + X(12);
		if ( Feed[i].Who != "" )
			W += WWho + X(6) + WK + X(6);
		if ( Cnt != "" )
			W += WCnt + X(14);
		Panel(C, X0, Y, W, X(23), A);
		Col = Feed[i].Col;
		Col.A = byte(255 * A);
		Rect(C, X0, Y + X(4), X(3), X(15), Col);
		X1 = X0 + X(14);
		if ( Feed[i].Who != "" )
		{
			// ник — цветом ступени уровня перка этого игрока (как уровень в карточке перка), не акцентом
			NameCol = TextColor;
			if ( KFPlayerReplicationInfo(Feed[i].PRI) != None )
			{
				PerkTier(KFPlayerReplicationInfo(Feed[i].PRI).ClientVeteranSkillLevel, false, Idx);
				NameCol = TierColor(Idx);
			}
			NameCol.A = byte(255 * A);
			Text(C, Feed[i].Who, X1, Y + X(3), H.LoadFont(6), 1.0, NameCol);
			Muted = MutedColor;
			Muted.A = byte(255 * A);
			Text(C, KilledText, X1 + WWho + X(6), Y + X(5), H.LoadFont(7), 0.9, Muted);
			X1 += WWho + X(6) + WK + X(6);
		}
		Text(C, Feed[i].Zed, X1, Y + X(3), H.LoadFont(6), 1.0, Col);
		X1 += WZed + X(8);
		if ( Cnt != "" )
		{
			Rect(C, X1, Y + X(3), WCnt + X(10), X(17), MakeColor(Col.R, Col.G, Col.B, byte(Max(1, 55 * A))));
			Text(C, Cnt, X1 + X(5), Y + X(3), H.LoadFont(6), 1.0, Col);
		}
	}
	if ( Feed.Length == 0 )
		return 0;
	return Feed.Length * RowH + X(6);
}

function float TextW(Canvas C, HUDKillingFloor H, string T, int FontN, float Scale)
{
	local float XL, YL;

	if ( T == "" )
		return 0;
	C.Font = H.LoadFont(FontN);
	C.FontScaleX = Scale * S;
	C.FontScaleY = Scale * S;
	C.StrLen(T, XL, YL);
	C.FontScaleX = 1;
	C.FontScaleY = 1;
	return XL;
}

// ---------- чтение полей Sunrise по имени ----------

function string Prop(Object O, string N)
{
	local string R;

	if ( O == None )
		return "";
	R = O.GetPropertyText(N);
	if ( Left(R, 1) == "\"" )
		R = Mid(R, 1, Len(R) - 2);
	return R;
}

// Логическое поле: GetPropertyText в русской KF отдаёт «Истина»/«Ложь» (string(true) — так же)
function bool PropBool(Object O, string N)
{
	local string R;

	R = Prop(O, N);
	return R ~= "True" || R ~= string(true);
}

// Value внутри структуры NumericWidget, -1 если поля нет (сервер не Sunrise)
function int WidgetValue(Object O, string N)
{
	local string R;
	local int i;

	R = Prop(O, N);
	i = InStr(R, "Value=");
	if ( i < 0 )
		return -1;
	R = Mid(R, i + 6);
	return int(R);
}

// TextureScale=0 у виджета, объявленного только в классе сервера


// ---------- прячем худ сервера ----------

// Frame-local presentation state only. Never zero or rewrite the server widgets.
function HideServerHUD(HUDKillingFloor H)
{
	PresentationHUD = H;
	SavedHUDAlpha = H.KFHUDAlpha;
	SavedPortraitX = H.PortraitX;
	SavedConsoleX = H.ConsoleMessagePosX;
	SavedConsoleY = H.ConsoleMessagePosY;
	H.KFHUDAlpha = 0;
	H.PortraitX = 1.1;
}

function RestoreFrameState()
{
	local int i;
	local PlayerController PC;
	local Pawn P;
	local Actor SearchWorld;

	if ( FlagPawnName != 'None' )
	{
		if ( ViewportOwner != None )
			PC = ViewportOwner.Actor;
		if ( PC != None )
			P = PC.Pawn;
		if ( P != None && !P.bDeleteMe && P.Name == FlagPawnName && P.Level.Outer.Name == FlagPawnMap )
			P.bHideRegularHUD = SavedPawnHide;
		else
		{
			// Possession changed during this frame. Restore the original pawn if it is still live.
			if ( PresentationHUD != None && !PresentationHUD.bDeleteMe )
				SearchWorld = PresentationHUD;
			else
				SearchWorld = PC;
			if ( SearchWorld != None && SearchWorld.Level != None && SearchWorld.Level.Outer.Name == FlagPawnMap )
				foreach SearchWorld.DynamicActors(class'Pawn', P)
					if ( !P.bDeleteMe && P.Name == FlagPawnName )
					{
						P.bHideRegularHUD = SavedPawnHide;
						break;
					}
		}
		FlagPawnName = 'None';
	}
	if ( PresentationHUD != None && !PresentationHUD.bDeleteMe )
	{
		if ( bFlagHidden && VisionPass != None )
			for ( i = 0; i < PresentationHUD.Overlays.Length; i++ )
				if ( PresentationHUD.Overlays[i] == VisionPass )
				{
					PresentationHUD.Overlays.Remove(i, 1);
					break;
				}
		PresentationHUD.KFHUDAlpha = SavedHUDAlpha;
		PresentationHUD.PortraitX = SavedPortraitX;
		PresentationHUD.ConsoleMessagePosX = SavedConsoleX;
		PresentationHUD.ConsoleMessagePosY = SavedConsoleY;
	}
	PresentationHUD = None;
	if ( SavedGRI != None && LastHUD != None && !LastHUD.bDeleteMe && LastHUD.KFGRI == None )
		LastHUD.KFGRI = SavedGRI;
	SavedGRI = None;
}

// Let the original HUD own special screens and externally requested hiding.
function bool NativeScreen(HUDKillingFloor H)
{
	local KFPlayerReplicationInfo PRI;
	local KFGameReplicationInfo GRI;
	local PlayerController PC;

	if ( H == None || H.bDeleteMe || H.bHideHUD || H.bShowDebugInfo )
		return true;
	PC = H.PlayerOwner;
	if ( PC == None )
		return true;
	PRI = KFPlayerReplicationInfo(PC.PlayerReplicationInfo);
	GRI = KFGameReplicationInfo(PC.GameReplicationInfo);
	return (PRI != None && PRI.bViewingMatineeCinematic)
		|| (GRI != None && GRI.EndGameType > 0)
		|| (PC.Pawn != None && PC.Pawn.bHideRegularHUD)
		|| (KFPlayerController(PC) != None && KFPlayerController(PC).bShopping);
}

function bool ShowDefeatWave(HUDKillingFloor H)
{
	local KFGameReplicationInfo GRI;
	local KFPlayerReplicationInfo PRI;
	local KFPlayerController PC;

	if ( H == None || H.bDeleteMe || H.bHideHUD || H.bShowDebugInfo || !H.IsA('SRHUDKillingFloor') )
		return false;
	PC = KFPlayerController(H.PlayerOwner);
	if ( PC == None || PC.bShopping )
		return false;
	PRI = KFPlayerReplicationInfo(PC.PlayerReplicationInfo);
	if ( PRI != None && PRI.bViewingMatineeCinematic )
		return false;
	GRI = KFGameReplicationInfo(PC.GameReplicationInfo);
	return GRI != None && GRI.bMatchHasBegun && GRI.EndGameType == 1
		&& (PC.Pawn == None || PC.Pawn.Health <= 0 || PC.IsDead() || PC.IsSpectating()
			|| (PRI != None && PRI.bOnlySpectator));
}

function SyncHUD()
{
	local PlayerController PC;
	local HUDKillingFloor H;

	if ( ViewportOwner == None || ViewportOwner.Actor == None )
		return;
	PC = ViewportOwner.Actor;
	H = HUDKillingFloor(PC.myHUD);
	if ( (ObservedLevel != None && ObservedLevel != PC.Level) || (LastHUD != None && LastHUD != H) )
		NotifyLevelChange();
	ObservedLevel = PC.Level;
	LastHUD = H;
}

function RestoreArrow()
{
	if ( ArrowOwner != None && !ArrowOwner.bDeleteMe && ArrowOwner.Skins.Length > 0
		&& ArrowOwner.Skins[0] == ArrowMat )
		ArrowOwner.Skins = SavedArrowSkins;
	ArrowOwner = None;
	SavedArrowSkins.Length = 0;
}

// Оружие, у которого HudImage не подгрузился (PreloadAssets не вызван на клиенте, например
// ChainsawM из Mswp): грузим по HudImageRef сами — иначе в меню выбора пустая ячейка.
function FixWeaponIcons(Pawn P)
{
	// DynamicLoadObject for weapon HudImage refs correlates with heap corruption on this
	// mod stack; skip runtime texture loading (missing custom weapon icons are non-fatal).
	if ( ViewportOwner != None && ViewportOwner.Actor != None && ViewportOwner.Actor.Level != None )
		NextIconFix = ViewportOwner.Actor.Level.TimeSeconds + 5.0;
}

// ---------- рисование ----------

function float X(float V) { return V * S; }

function SetColor(Canvas C, color Col, optional float AlphaMul)
{
	C.DrawColor = Col;
	if ( AlphaMul > 0 )
		C.DrawColor.A = byte(FMin(255, float(Col.A) * AlphaMul));
}

function Panel(Canvas C, float PX, float PY, float W, float H, optional float AlphaMul)
{
	if ( bMeasure )
		return;
	if ( AlphaMul <= 0 )
		AlphaMul = 1.0;
	SetColor(C, PanelColor, AlphaMul);
	C.DrawColor.A = byte(FMin(255, float(PanelAlpha) * AlphaMul));
	C.SetPos(PX, PY);
	C.DrawTileStretched(Texture'MHPanel', W, H);
	// блик сверху — эффект стекла
	C.SetDrawColor(255, 255, 255, byte(FMin(255, 255 * AlphaMul)));
	C.SetPos(PX, PY);
	C.DrawTileStretched(Texture'MHSheen', W, H);
	SetColor(C, EdgeColor, AlphaMul);
	C.SetPos(PX, PY);
	C.DrawTileStretched(Texture'MHPanelEdge', W, H);
}

function Rect(Canvas C, float PX, float PY, float W, float H, color Col)
{
	if ( bMeasure )
		return;
	C.DrawColor = Col;
	C.SetPos(PX, PY);
	C.DrawTile(Texture'MHWhite', W, H, 0, 0, 8, 8);
}

function Icon(Canvas C, Material M, float PX, float PY, float Size)
{
	if ( bMeasure )
		return;
	C.SetDrawColor(255, 255, 255, 255);
	C.SetPos(PX, PY);
	C.DrawTile(M, Size, Size, 0, 0, M.MaterialUSize(), M.MaterialVSize());
}

// Align: 0 слева, 1 по центру, 2 справа. Возвращает ширину текста.
// Цвета худа от акцента: основной и панель магазина/XP — сам акцент; стекло — тёмное с лёгким оттенком акцента;
// рамки — светлый оттенок акцента. Число множителя XP — свой цвет (XPNumColor, янтарь прокачки), не акцент.
function ApplyAccent(color A)
{
	AccentColor = A;
	ArrowColor = A;
	PanelColor = MakeColor(byte(default.PanelBase.R + A.R * 0.08), byte(default.PanelBase.G + A.G * 0.08),
		byte(default.PanelBase.B + A.B * 0.08), default.PanelColor.A);
	EdgeColor = MakeColor(byte((255 + A.R) / 2), byte((255 + A.G) / 2), byte((255 + A.B) / 2), default.EdgeColor.A);
	// текст худа с оттенком акцента (автор: белый/серый текст меняется с акцентом)
	TextColor = MakeColor(byte(default.TextColor.R + (A.R - default.TextColor.R) * 0.12),
		byte(default.TextColor.G + (A.G - default.TextColor.G) * 0.12), byte(default.TextColor.B + (A.B - default.TextColor.B) * 0.12), 255);
	MutedColor = MakeColor(byte(default.MutedColor.R + (A.R - default.MutedColor.R) * 0.18),
		byte(default.MutedColor.G + (A.G - default.MutedColor.G) * 0.18), byte(default.MutedColor.B + (A.B - default.MutedColor.B) * 0.18), 255);
}

// 3D-стрелка к магазину (актёр ShopDirPointer худа KF/Sunrise): текстура цвета акцента из ModernHUD.Accent.<цвет>_Arrow
function ArrowSkin(HUDKillingFloor H)
{
	local Material M;

	if ( H.ShopDirPointer == None )
		return;
	if ( ArrowOwner != H.ShopDirPointer )
	{
		RestoreArrow();
		ArrowOwner = H.ShopDirPointer;
		SavedArrowSkins = ArrowOwner.Skins;
	}
	if ( ArrowFor != class'MHAccent'.static.Current() || ArrowMat == None )
	{
		ArrowFor = class'MHAccent'.static.Current();
		ArrowMat = Material(DynamicLoadObject("ModernHUD.Accent." $ ArrowFor $ "_Arrow", class'Material', true));
	}
	M = ArrowMat;
	if ( M != None && (H.ShopDirPointer.Skins.Length == 0 || H.ShopDirPointer.Skins[0] != M) )
		H.ShopDirPointer.Skins[0] = M;
}

function float Text(Canvas C, coerce string T, float PX, float PY, Font F, float Scale, color Col, optional int Align)
{
	local float XL, YL;

	C.Font = F;
	C.FontScaleX = Scale * S;
	C.FontScaleY = Scale * S;
	C.StrLen(T, XL, YL);
	if ( Align == 1 )
		PX -= XL / 2;
	else if ( Align == 2 )
		PX -= XL;
	if ( !bMeasure )
	{
		C.DrawColor = Col;
		C.SetPos(PX, PY);
		C.DrawTextClipped(T);
	}
	C.FontScaleX = 1;
	C.FontScaleY = 1;
	return XL;
}

function Bar(Canvas C, float PX, float PY, float W, float H, float Frac, color Col)
{
	local color Track;

	Track = TextColor;
	Track.A = 18;
	Rect(C, PX, PY, W, H, Track);
	Frac = FClamp(Frac, 0, 1);
	if ( Frac > 0 )
		Rect(C, PX, PY, W * Frac, H, Col);
}

// Кольцо из атласа 8x8 по 128 px: кадр = доля
function Ring(Canvas C, Material Atlas, float CX, float CY, float Size, float Frac, color Col)
{
	local int K;

	K = Clamp(int(FClamp(Frac, 0, 1) * 63 + 0.5), 0, 63);
	C.DrawColor = Col;
	C.SetPos(CX - Size / 2, CY - Size / 2);
	C.DrawTile(Atlas, Size, Size, (K % 8) * 128, (K / 8) * 128, 128, 128);
}

// Read the owned arrays directly: no temporary array<string> function argument
// or string-array copy/destruction in the render path.
function bool HasSeenMessage(string N)
{
	local int i;

	for ( i = 0; i < SeenMsgClasses.Length; i++ )
		if ( SeenMsgClasses[i] ~= N )
			return true;
	return false;
}

function bool IsToastMessage(string N)
{
	local int i;

	for ( i = 0; i < ToastMessages.Length; i++ )
		if ( ToastMessages[i] ~= N )
			return true;
	return false;
}

function bool IsSilentMessage(string N)
{
	local int i;

	for ( i = 0; i < SilentMessages.Length; i++ )
		if ( SilentMessages[i] ~= N )
			return true;
	return false;
}

function bool HasLoggedStimPlayer(string N)
{
	local int i;

	for ( i = 0; i < StimLogged.Length; i++ )
		if ( StimLogged[i] ~= N )
			return true;
	return false;
}

function UpdatePerkArt(PlayerController PC)
{
    local KFPlayerReplicationInfo PRI;
    local class<KFVeterancyTypes> V;

    if ( PC == None || PC.Level == None || !default.bEnabled )
        return;
    PRI = KFPlayerReplicationInfo(PC.PlayerReplicationInfo);
    if ( PRI == None || PRI.ClientVeteranSkill == None )
        return;
    V = PRI.ClientVeteranSkill;
    if ( V != CachedVet || PRI.ClientVeteranSkillLevel != PerkLoadLevel )
    {
        PerkLoadLevel = PRI.ClientVeteranSkillLevel;
        bPerkLoadPending = true;
        NextPerkLoad = 0;
        PerkLoadAttempts = 0;
    }
    if ( bPerkLoadPending && PerkLoadAttempts < 5 && PC.Level.TimeSeconds >= NextPerkLoad )
    {
        PerkLoadAttempts++;
        LoadPerkInfo(V);
        NextPerkLoad = PC.Level.TimeSeconds + 2.0;
    }
}

function float AbilityCharge(Canvas C, HUDKillingFloor H, int Value, string Label, Material Art, float RX, float PY)
{
    local float NW, LW;

    NW = Text(C, Value $ "%", RX, PY + X(4), H.LoadFont(1), 1.0, TextColor, 2);
    Icon(C, Art, RX - NW - X(34), PY + X(11), X(28));
    LW = Text(C, "[ " $ Label $ " ]", RX, PY + X(44), H.LoadFont(8), 0.9, AccentColor, 2);
    return FMax(NW + X(34), LW);
}

event Tick(float DeltaTime)
{
	local PlayerController PC;
	local Pawn P;

	if ( ViewportOwner == None )
		return;
	PC = ViewportOwner.Actor;
	if ( PC == None )
		return;

	SyncHUD();
	if ( !default.bEnabled )
	{
		RestoreArrow();
		return;
	}
	if ( LastHUD != None && LastHUD.IsA('SRHUDKillingFloor') && !bHealthReaderTried )
	{
		bHealthReaderTried = true;
		HealthReader = class<MHHealthReader>(DynamicLoadObject("ModernHUDM.MHServerHealth", class'Class', true));
	}
	if ( bWheel && PC.Pawn != None )
		UpdateWheelArt(PC.Pawn);

	// Deferred from PostRender: DynamicLoadObject for weapon HUD images.
	if ( PC.Level != None && PC.Level.TimeSeconds >= NextIconFix )
	{
		P = PC.Pawn;
		if ( P != None )
			FixWeaponIcons(P);
	}

	UpdatePerkArt(PC);
}

// Native HUD overlays normally draw after DrawHUD. Our replacement DrawHUD runs
// in Interaction.PostRender, so defer just the grenade layer until it is finished.
// The original actor, rendering function, filters and projectile timers stay intact.
function DeferWarnings(HUDKillingFloor H)
{
	local int i, n;

	if ( H == None || H.PawnOwner == None || H.PawnOwner.Health <= 0 )
		return;
	for ( i = H.Overlays.Length - 1; i >= 0; i-- )
		if ( H.Overlays[i] != None && !H.Overlays[i].bDeleteMe && H.Overlays[i].IsA('NadeWarnHUDO') )
		{
			WarningHUD = H;
			n = DeferredWarnings.Length;
			DeferredWarnings[n] = H.Overlays[i];
			WarningIndices[n] = i;
			H.Overlays.Remove(i, 1);
		}
}

function FinishWarnings(optional Canvas C)
{
	local HUDKillingFloor H;
	local HudOverlay O;
	local int i, j, At;
	local bool Found;
	local Plane OldMod;
	local color OldColor;

	H = WarningHUD;
	WarningHUD = None;
	if ( H != None && !H.bDeleteMe )
	{
		// Restore ascending original positions without replacing other overlays.
		for ( i = DeferredWarnings.Length - 1; i >= 0; i-- )
		{
			O = DeferredWarnings[i];
			if ( O == None || O.bDeleteMe || O.Owner != H )
				continue;
			Found = false;
			for ( j = 0; j < H.Overlays.Length; j++ )
				if ( H.Overlays[j] == O )
					Found = true;
			if ( !Found )
			{
				At = Min(WarningIndices[i], H.Overlays.Length);
				H.Overlays.Insert(At, 1);
				H.Overlays[At] = O;
			}
		}
		if ( C != None && !NativeScreen(H) && !H.bShowScoreBoard
			&& H.PlayerOwner != None && H.PlayerOwner.myHUD == H )
		{
			OldMod = C.ColorModulate;
			OldColor = C.DrawColor;
			C.Reset();
			C.ColorModulate.X = 1;
			C.ColorModulate.Y = 1;
			C.ColorModulate.Z = 1;
			C.ColorModulate.W = H.HudOpacity / 255.0;
			for ( i = DeferredWarnings.Length - 1; i >= 0; i-- )
			{
				O = DeferredWarnings[i];
				if ( O != None && !O.bDeleteMe && O.Owner == H )
					O.Render(C);
			}
			C.Reset();
			C.ColorModulate = OldMod;
			C.DrawColor = OldColor;
		}
	}
	DeferredWarnings.Length = 0;
	WarningIndices.Length = 0;
}

function PostRender(Canvas C)
{
	DrawModernFrame(C);
	FinishWarnings(C); // Runs even when DrawModernFrame takes an early return.
	if ( ViewportOwner != None )
		class'MHCrosshair'.static.DrawGame(C, ViewportOwner.Actor);
}

function DrawModernFrame(Canvas C)
{
	local PlayerController PC;
	local HUDKillingFloor H, DefeatHUD;
	local KFPlayerReplicationInfo KFPRI;
	local KFGameReplicationInfo GRI;
	local Pawn P;
	local GUIController GC;
	local Plane OldMod;
	local bool bOwnScores;

	bOwnScores = RestoreScoreFlag();
	if ( SavedGRI != None && ShowDefeatWave(LastHUD) )
		DefeatHUD = LastHUD;
	RestoreFrameState();
	RenderCalls++;
	// основной цвет худа = акцент меню (вкладка «Интерфейс»), читаем каждый кадр — смена видна сразу
	ApplyAccent(class'MHMainLook'.static.AccentColor());
	if ( ViewportOwner != None )
		RestoreVoiceMenu();
	if ( bDebug )
	{
		C.Reset();
		C.Font = C.SmallFont;
		C.SetDrawColor(255, 255, 0, 255);
		C.SetPos(4, C.ClipY * 0.45);
		C.DrawText("MH f=" $ RenderCalls $ " s=" $ StopReason $ " en=" $ default.bEnabled);
	}
	if ( RenderCalls % 3000 == 0 )
		Log("ModernHUD: alive, frames=" $ RenderCalls $ " stop=" $ StopReason);
	if ( StopReason != LoggedReason )
	{
		LoggedReason = StopReason;
		Log("ModernHUD: stop=" $ StopReason);
	}
	StopReason = "disabled";
	if ( !default.bEnabled )
		return;
	StopReason = "no player";
	if ( ViewportOwner == None )
		return;
	PC = ViewportOwner.Actor;
	if ( PC == None )
		return;
	StopReason = "no KF hud";
	H = HUDKillingFloor(PC.myHUD);
	if ( H == None )
		return;
	ArrowSkin(H);
	// худ нужен PreRender (HideByFlag) и до первого появления в игре: лобби, вход наблюдателем
	if ( LastHUD == None )
		LastHUD = H;
	StopReason = "hud hidden/scoreboard";
	if ( NativeScreen(H) )
	{
		if ( H == DefeatHUD )
		{
			C.Reset();
			C.Style = 5;
			S = C.ClipY / 768.0;
			DrawWave(C, H, KFGameReplicationInfo(PC.GameReplicationInfo), None, true);
		}
		return;
	}
	if ( H.bShowScoreBoard )
	{
		DrawTab(C, H, PC, bOwnScores);
		return;
	}
	P = PC.Pawn;
	KFPRI = KFPlayerReplicationInfo(PC.PlayerReplicationInfo);
	GRI = KFGameReplicationInfo(PC.GameReplicationInfo);
	StopReason = "no pawn/dead/spectator";
	if ( P == None || P.Health <= 0 || KFPRI == None || KFPRI.bOnlySpectator || PC.IsDead() || PC.IsSpectating() )
	{
		// мёртвый/наблюдатель: сервер в этом случае рисует только DrawSpectatingHud — кольцо волны,
		// магазин (DrawKFHUDTextElements), сообщения и портрет. Их мы у него выключили — рисуем свои,
		// без карточки перка, оружия и денег. Расстояние до магазина — от камеры (за кем смотрим).
		StopReason = "spectating";
		C.Reset();
		C.Style = 5;
		S = C.ClipY / 768.0;
		if ( bHideServerHUD )
		{
			CaptureKills(H);   // иначе в лобби/после смерти лента — старыми сообщениями сервера
			UpdateStatsHdl(H);
		}
		// 3D-стрелка к магазину: её ставит DrawKFHUDTextElements, а у сервера он сейчас пропущен (KFGRI = None,
		// см. HideByFlag) — зовём сами, невидимо: круг и числа не видны, стрелка (актёр) рисуется
		if ( bHideServerHUD && H.KFGRI != None )
		{
			OldMod = C.ColorModulate;
			C.ColorModulate.W = 0;
			H.DrawKFHUDTextElements(C);
			C.ColorModulate = OldMod;
			C.Reset();
			C.Style = 5;
		}
		FeedTop = C.SizeX / 10.0 + X(42);
		// открыто лобби: панели худа были бы под его окнами — только лента убийств
		GC = GUIController(ViewportOwner.GUIController);
		if ( GC != None && LobbyMenu(GC.ActivePage) != None )
		{
			StopReason = "lobby";
			DrawFeed(C, H, X(230));
			return;
		}
		if ( KFPRI != None )
		{
			if ( PC.ViewTarget != None )
				DrawShop(C, H, PC.ViewTarget.Location, GRI, KFPRI);
			else
				DrawShop(C, H, PC.Location, GRI, KFPRI);
		}
		DrawWave(C, H, GRI, None);
		FeedTop += DrawFeed(C, H, FeedTop);
		DrawTalker(C, H, PC);
		DrawStats(C, H, DrawToasts(C, H, CenterNoticeTop(C, H)) + X(4));
		DrawVoiceMenu(C, H);
		return;
	}
	StopReason = "shopping";
	if ( KFPlayerController(PC) != None && KFPlayerController(PC).bShopping )
		return;
	StopReason = "drawing";

	if ( bFlagHidden )
		ServerPass(C, H, PC);
	if ( !bLoggedDraw )
	{
		bLoggedDraw = true;
		Log("ModernHUD: drawing, HUD=" $ H.Class.Name $ " perk=" $ KFPRI.ClientVeteranSkill);
	}

	if ( !bLoggedCanvas )
	{
		bLoggedCanvas = true;
		Log("ModernHUD: canvas size=" $ C.SizeX $ "x" $ C.SizeY $ " clip=" $ C.ClipX $ "," $ C.ClipY
			$ " org=" $ C.OrgX $ "," $ C.OrgY $ " kfa=" $ H.KFHUDAlpha $ " hcs=" $ H.HudCanvasScale);
	}
	C.Reset();
	C.Style = 5; // STY_Alpha
	S = C.ClipY / 768.0;

	// FixWeaponIcons deferred to Tick to avoid DynamicLoadObject during PostRender.
	if ( bHideServerHUD )
	{
		CaptureKills(H);
		UpdateStatsHdl(H);
	}

	FeedTop = C.SizeX / 10.0 + X(42);
	DrawShop(C, H, P.Location, GRI, KFPRI);
	DrawWave(C, H, GRI, P);
	FeedTop += DrawFeed(C, H, FeedTop);
	DrawTalker(C, H, PC);
	DrawStim(C, H, PC, KFPRI);
	DrawPerkCounters(C, H, P, KFPRI);
	DrawVitals(C, H, P, KFPRI);
	DrawZedTime(C, H);
	DrawWeapon(C, H, P, KFPRI, GRI);
	DrawGauges(C, H, P, KFPRI);
	DrawStats(C, H, DrawToasts(C, H, CenterNoticeTop(C, H)) + X(4));
	DrawVoiceMenu(C, H);
	if ( bWheel )
		DrawWheel(C, H, P);
}

// Верх-лево, одна панель как в макете (mockup.png): слева окно под 3D-стрелку сервера
// (центр в её экранной точке SizeX/18), справа «МАГАЗИН», метры цветом стрелки, время и значок XP.
// Подробный множитель (bShowDetailedExpMod) — строками ниже в той же панели, она вытягивается вниз.
function DrawShop(Canvas C, HUDKillingFloor H, vector Loc, KFGameReplicationInfo GRI, KFPlayerReplicationInfo KFPRI)
{
	local float A, Half, NX, PX0, Y0, W, Hgt, Dist, XW, BW, RowH;
	local string T, TXP, TXPN;
	local int i;
	local bool bXP;
	local color Col;

	// конец игры: сервер пропускает DrawKFHUDTextElements (стрелку и расстояние) — и мы
	if ( GRI == None || GRI.CurrentShop == None || GRI.EndGameType > 0 )
		return;
	Dist = VSize(GRI.CurrentShop.Location - Loc) / 50.0;

	A = C.SizeX / 18.0;
	Half = X(48);   // стрелка при повороте выходит за X(42)
	Y0 = FMax(X(6), A - Half);
	PX0 = FMax(X(6), A - Half - X(4));
	NX = A + Half + X(10);
	bXP = PropBool(KFPRI, "bExpModValuesReady");
	XPN = 0;
	if ( bXP && PropBool(H, "bShowDetailedExpMod") )
		FillXP(KFPRI, false);
	// ширина по содержимому: время + значок XP не должны вылезать за панель
	if ( PropBool(H, "bShowTime") )
		T = Prop(KFPRI, "PlayerLocalTime");
	if ( T != "" )
		XW = TextW(C, H, T, 6, 1.0) + X(10);
	if ( bXP && PropBool(H, "bShowExpModifier") )
	{
		TXPN = FormatMul(float(Prop(KFPRI, "CurrentTotalExpMod")));
		TXP = XPText @ TXPN;
		BW = TextW(C, H, TXP, 7, 0.9) + X(12);
	}
	W = FMax(NX + X(150) - PX0, NX + XW + BW + X(12) - PX0);
	RowH = X(18);
	Hgt = A + Half - Y0 + X(4);
	if ( XPN > 0 )
		Hgt += X(4) + XPN * RowH + X(6);   // строка «всего» уже в значке XP
	// стекло — только справа от окна стрелки и под ним: 3D-стрелку сервер рисует раньше нас,
	// заливка поверх неё её затемняла. Окно — одна рамка.
	Panel(C, NX - X(10), Y0 - X(4), PX0 + W - (NX - X(10)), A + Half - Y0 + X(8));
	if ( XPN > 0 )
		Panel(C, PX0, A + Half + X(4), W, Hgt + Y0 - (A + Half + X(4)));
	SetColor(C, EdgeColor);
	C.SetPos(A - Half, Y0);
	C.DrawTileStretched(Texture'MHPanelEdge', 2 * Half, 2 * Half);

	Text(C, ShopText, NX, Y0 + X(4), H.LoadFont(8), 0.9, MutedColor);
	i = int(Dist);
	XW = Text(C, i, NX, Y0 + X(18), H.LoadFont(3), 1.0, ArrowColor);
	Text(C, "м", NX + XW + X(4), Y0 + X(30), H.LoadFont(7), 0.9, MutedColor);
	XW = 0;
	if ( T != "" )
		XW = Text(C, T, NX, Y0 + X(58), H.LoadFont(6), 1.0, TextColor) + X(10);
	if ( TXP != "" )
	{
		Rect(C, NX + XW, Y0 + X(57), BW, X(19), MakeColor(ArrowColor.R, ArrowColor.G, ArrowColor.B, 40));
		SetColor(C, ArrowColor);
		C.SetPos(NX + XW, Y0 + X(57));
		C.DrawTileStretched(Texture'MHPanelEdge', BW, X(19));
		// «XP x» цветом акцента, число — своим цветом
		Text(C, TXPN, NX + XW + X(6) + TextW(C, H, XPText $ " ", 7, 0.9), Y0 + X(59), H.LoadFont(7), 0.9, XPNumColor);
		Text(C, XPText, NX + XW + X(6), Y0 + X(59), H.LoadFont(7), 0.9, ArrowColor);
	}
	// подробный XP: база, престиж, оружие, волна — под окном стрелки, во всю ширину панели.
	// Нулевые надбавки (оружие без бонуса) — приглушённо, чтобы было видно, что их нет
	for ( i = 0; i < XPN; i++ )
	{
		Col = TextColor;
		if ( XPZero[i] != 0 )
			Col = MutedColor;
		Text(C, XPL[i], PX0 + X(12), A + Half + X(9) + i * RowH, H.LoadFont(7), 0.9, MutedColor);
		Text(C, XPV[i], PX0 + W - X(12), A + Half + X(9) + i * RowH, H.LoadFont(7), 0.9, Col, 2);
	}
	FeedTop = Y0 + Hgt + X(10);
}

// Строки подробного множителя в XPL/XPV, как DrawDetailedExpMod Sunrise: нулевые надбавки не выводятся
// (сервер присылает 0, если у оружия/престижа/волны бонуса нет). bTotal — первой строкой общий множитель.
function FillXP(KFPlayerReplicationInfo KFPRI, bool bTotal)
{
	local float M;

	XPN = 0;
	if ( bTotal )
	{
		XPL[XPN] = XPTotalText;  XPV[XPN] = FormatMul(float(Prop(KFPRI, "CurrentTotalExpMod"))) $ "x";
		XPZero[XPN] = 0;  XPN++;
	}
	XPL[XPN] = XPBaseText;  XPV[XPN] = FormatMul(float(Prop(KFPRI, "CurrentBaseMod"))) $ "x";
	XPZero[XPN] = 0;  XPN++;
	M = float(Prop(KFPRI, "CurrentPrestigeMod"));
	if ( M > 0 )
	{
		XPL[XPN] = XPPrestigeText;  XPV[XPN] = "+" $ FormatMul(M) $ "x";  XPZero[XPN] = 0;  XPN++;
	}
	M = float(Prop(KFPRI, "CurrentWeaponMod"));
	if ( M > 0 )
	{
		XPL[XPN] = XPWeaponText;  XPV[XPN] = "+" $ FormatMul(M) $ "x";  XPZero[XPN] = 0;  XPN++;
	}
	M = float(Prop(KFPRI, "CurrentWaveMod"));
	if ( M > 0 )
	{
		XPL[XPN] = XPWaveText;  XPV[XPN] = "+" $ FormatMul(M) $ "x";  XPZero[XPN] = 0;  XPN++;
	}
}

// Подробный множитель опыта (настройка сервера bShowDetailedExpMod; у Sunrise — DrawDetailedExpMod
// в (10, 270)). bAll — для таблицы: показать и общий множитель. Возвращает занятую высоту.
function float DrawXP(Canvas C, HUDKillingFloor H, KFPlayerReplicationInfo KFPRI, float PX, float PY, bool bAll)
{
	local int i;
	local float W, RowH;
	local color Col;

	if ( !( PropBool(KFPRI, "bExpModValuesReady") ) )
		return 0;
	XPN = 0;
	if ( PropBool(H, "bShowDetailedExpMod") )
		FillXP(KFPRI, true);
	else if ( bAll && PropBool(H, "bShowExpModifier") )
	{
		XPL[0] = XPTotalText;  XPV[0] = FormatMul(float(Prop(KFPRI, "CurrentTotalExpMod"))) $ "x";
		XPZero[0] = 0;
		XPN = 1;
	}
	if ( XPN == 0 )
		return 0;
	RowH = X(20);
	W = X(170);
	Panel(C, PX, PY, W, X(10) + XPN * RowH);
	for ( i = 0; i < XPN; i++ )
	{
		Col = TextColor;
		if ( i == 0 )
			Col = AccentColor;
		else if ( XPZero[i] != 0 )
			Col = MutedColor;
		Text(C, XPL[i], PX + X(12), PY + X(5) + i * RowH, H.LoadFont(7), 0.9, MutedColor);
		Text(C, XPV[i], PX + W - X(12), PY + X(5) + i * RowH, H.LoadFont(7), 0.9, Col, 2);
	}
	return X(10) + XPN * RowH + X(8);
}

// 2.5 -> "2.50", как FormatExpMultiplier Sunrise
function string FormatMul(float M)
{
	local int W, D;

	W = int(M);
	D = int((M - W) * 100.0 + 0.5);
	if ( D >= 100 )
	{
		W++;
		D = 0;
	}
	return W $ "." $ Right("0" $ D, 2);
}

// Верх-право: кольцо волны. Во время волны — сколько зедов осталось, между волнами — таймер.
function DrawWave(Canvas C, HUDKillingFloor H, KFGameReplicationInfo GRI, Pawn P, optional bool bDefeat)
{
	local float CX, CY, R, Frac;
	local string Big, Small;
	local color Col;
	local int Wave, T, Zeds;
	local float Spd, SY;
	local bool bInWave;

	if ( GRI == None || !GRI.bMatchHasBegun || (GRI.EndGameType > 0 && !bDefeat) )
		return;
	// по имени: так берётся самое «нижнее» поле класса GRI сервера (TimeToNextWave читали
	// напрямую — получали 0, а у сервера 00:10)
	T = int(Prop(GRI, "TimeToNextWave"));
	Zeds = int(Prop(GRI, "MaxMonsters"));
	bInWave = PropBool(GRI, "bWaveInProgress");
	R = X(124);
	// центр круга Sunrise: (ClipX - Size/2, Size/2 - 20), Size = min(256 * ширина / 1024, 256)
	CX = C.ClipX - FMin(256.0 * C.SizeX / 1024.0, 256.0) / 2;
	CY = FMax(R / 2 + X(8), FMin(256.0 * C.SizeX / 1024.0, 256.0) / 2 - 20 - X(30));
	Wave = int(Prop(GRI, "WaveNumber")) + 1;
	if ( Wave != LastWave )
	{
		LastWave = Wave;
		WaveMaxSeen = 0;
	}
	if ( bInWave )
	{
		WaveMaxSeen = FMax(WaveMaxSeen, Zeds);
		Frac = float(Zeds) / FMax(1, WaveMaxSeen);   // кольцо убывает вместе с зедами
		Big = string(Zeds);
		Small = ZedsText;
		Col = AccentColor;
		BreakTotal = 0;
	}
	else
	{
		BreakTotal = FMax(BreakTotal, T);
		Frac = float(T) / FMax(1, BreakTotal);
		Big = (T / 60) $ ":" $ Right("0" $ (T - (T / 60) * 60), 2);
		Small = UntilWaveText;
		Col = CashColor;
	}
	C.DrawColor = PanelColor;
	C.DrawColor.A = PanelAlpha;
	C.SetPos(CX - R / 2, CY - R / 2);
	C.DrawTile(Texture'MHDisc', R, R, 0, 0, 128, 128);
	Ring(C, Texture'MHRing', CX, CY, R, 1.0, MakeColor(255, 255, 255, 26));
	Ring(C, Texture'MHRing', CX, CY, R, Frac, Col);
	Text(C, Big, CX, CY - X(26), H.LoadFont(1), 1.0, TextColor, 1);
	Text(C, Small, CX, CY + X(16), H.LoadFont(8), 0.9, MutedColor, 1);
	Panel(C, CX - X(58), CY + R / 2 + X(6), X(116), X(26));
	Text(C, WaveText @ Wave @ "/" @ GRI.FinalWave, CX, CY + R / 2 + X(10), H.LoadFont(6), 1.0, TextColor, 1);
	// скорость под волной (место «0 / 180 uups» в макете): шевроны, полоса текущая/предельная
	// и мелко цифры «текущая / предельная», как DrawSpeed Sunrise (горизонтальная скорость). Мёртвому — нет
	if ( P == None || !PropBool(H, "bShowSpeed") )
		return;
	Spd = VSize(P.Velocity * vect(1, 1, 0));
	SY = CY + R / 2 + X(38);
	C.DrawColor = ArrowColor;
	C.SetPos(CX - X(58), SY - X(3));
	C.DrawTile(Texture'IcoSpeed', X(18), X(18), 0, 0, 64, 64);
	Small = " / " $ int(P.GroundSpeed);
	Frac = TextW(C, H, Small, 8, 0.85);
	Frac += Text(C, int(Spd), CX + X(58) - Frac, SY - X(2), H.LoadFont(7), 0.85, TextColor, 2);
	Text(C, Small, CX + X(58), SY, H.LoadFont(8), 0.85, MutedColor, 2);
	Bar(C, CX - X(34), SY + X(4), FMax(X(20), X(86) - Frac), X(5), Spd / FMax(1, P.GroundSpeed), ArrowColor);
}

// Кто говорит в голосовом чате: портрет персонажа и ник (данные — стандартный портрет KF)
function DrawTalker(Canvas C, HUDKillingFloor H, PlayerController PC)
{
	local float PY, W, PW;
	local string Who, Label;
	local color Bar;
	local PlayerReplicationInfo PRI;
	local Material PortraitMat;
	local float Now;

	Now = PC.Level.TimeSeconds;
	// Z = Button bVoiceTalk в KF: собственный голос может не приходить как удалённый VoIP-событием.
	if ( PC.bVoiceTalk != 0 && PC.PlayerReplicationInfo != None )
	{
		ActiveTalker = PC.PlayerReplicationInfo;
		ActiveTalkerUntil = Now + 0.25;
	}
	// Так же, как HUDKillingFloor.Tick, используем событие последнего удалённого говорящего.
	else if ( H.LastPlayerIDTalkingTime > 0 && Now >= H.LastPlayerIDTalkingTime
		&& Now - H.LastPlayerIDTalkingTime < 0.15 && PC.GameReplicationInfo != None )
	{
		PRI = PC.GameReplicationInfo.FindPlayerByID(H.LastPlayerIDTalking);
		if ( PRI != None )
		{
			ActiveTalker = PRI;
			ActiveTalkerUntil = Now + 0.25;
		}
	}
	if ( ActiveTalker != None && !ActiveTalker.bDeleteMe && Now < ActiveTalkerUntil )
	{
		Who = ActiveTalker.PlayerName;
		PortraitMat = ActiveTalker.GetPortrait();
		Label = TalkingText;
		Bar = AccentColor;
	}
	else if ( H.Portrait != None && Now <= H.PortraitTime && H.PortraitPRI == None && H.Portrait == H.TraderPortrait )
	{
		Who = H.TraderString;
		PortraitMat = H.Portrait;
		Label = TraderText;
		Bar = CashColor;
	}
	else
		return;
	PY = FeedTop;
	// портрет — верхние 60% текстуры в её пропорциях (было 36x54 — лицо сжималось по ширине)
	PW = 0;
	if ( PortraitMat != None )
		PW = FClamp(X(54) * PortraitMat.MaterialUSize() / FMax(1, PortraitMat.MaterialVSize() * 0.6), X(30), X(60));
	// ширина по нику: длинный ник не вылезает за панель
	W = FMax(X(150), X(18) + PW + X(10) + FMax(TextW(C, H, Label, 8, 0.9), TextW(C, H, Who, 6, 1.0)) + X(14));
	Panel(C, X(8), PY, W, X(66));
	Rect(C, X(8), PY, X(3), X(66), Bar);
	if ( PortraitMat != None )
	{
		C.SetDrawColor(255, 255, 255, 255);
		C.SetPos(X(18), PY + X(6));
		C.DrawTile(PortraitMat, PW, X(54), 0, 0, PortraitMat.MaterialUSize(), PortraitMat.MaterialVSize() * 0.6);
	}
	Text(C, Label, X(18) + PW + X(10), PY + X(14), H.LoadFont(8), 0.9, MutedColor);
	Text(C, Who, X(18) + PW + X(10), PY + X(30), H.LoadFont(6), 1.0, TextColor);
}

// Суперсшприц (Sunrise DrawStimMedicList, у сервера выключен патчем): свой статус и кого уколол я.
// Место то же, что у сервера: слева, от 52% высоты.
function DrawStim(Canvas C, HUDKillingFloor H, PlayerController PC, KFPlayerReplicationInfo Own)
{
	local KFHumanPawn HP;
	local PlayerReplicationInfo PRI;
	local int i, j, n, Phase, Sec, MyID, SelfPhase, Secs[6], Phases[6];
	local string Names[6], Types[6], T;
	local bool bMine;
	local float XL, YL, LineH, HeaderY, Top, Bottom, W, PY, WL, WR, RX;

	MyID = Own.PlayerID;
	foreach PC.DynamicActors(class'KFHumanPawn', HP)
	{
		if ( HP.Health <= 0 || HP == PC.Pawn || HP.PlayerReplicationInfo == None )
			continue;
		PRI = HP.PlayerReplicationInfo;
		Phase = int(Prop(PRI, "StimPhaseHUD"));
		if ( Phase < 1 || Phase > 3 )
			continue;
		j = int(Prop(PRI, "StimHealerPlayerID"));
		// Current Sunrise accepts either the healer ID or an exact pawn reference.
		bMine = j != 0 && j == MyID;
		if ( !bMine && PC.Pawn != None && Prop(HP, "StimHealer") == (string(PC.Pawn.Class.Name) $ "'" $ string(PC.Pawn) $ "'") )
			bMine = true;
		if ( !bMine )
			continue;
		// диагностика: почему строка считается «моей» (автор её не колол) — раз на игрока
		if ( !HasLoggedStimPlayer(PRI.PlayerName) )
		{
			StimLogged[StimLogged.Length] = PRI.PlayerName;
			Log("ModernHUD: stim row" @ PRI.PlayerName @ "healerID=" $ Prop(PRI, "StimHealerPlayerID")
				@ "myID=" $ MyID @ "healer=" $ Prop(HP, "StimHealer") @ "myPawn=" $ PC.Pawn
				@ "type=" $ Prop(PRI, "StimTypeHUD"));
		}
		Sec = int(Prop(PRI, "StimSecondsHUD"));
		// по возрастанию секунд, как у сервера
		for ( i = 0; i < n; i++ )
			if ( Sec < Secs[i] || ( Sec == Secs[i] && Phase > Phases[i] ) )
				break;
		if ( i >= 6 )
			continue;
		for ( j = Min(n, 5); j > i; j-- )
		{
			Names[j] = Names[j - 1];
			Secs[j] = Secs[j - 1];
			Phases[j] = Phases[j - 1];
			Types[j] = Types[j - 1];
		}
		Names[i] = Left(PRI.PlayerName, 12);
		Secs[i] = Sec;
		Phases[i] = Phase;
		Types[i] = Prop(PRI, "StimTypeHUD");
		n = Min(n + 1, 6);
	}
	SelfPhase = int(Prop(Own, "StimPhaseHUD"));
	if ( SelfPhase == 0 && n == 0 )
		return;

	// геометрия строк сервера
	C.Font = H.GetConsoleFont(C);
	C.StrLen("Ag", XL, YL);
	LineH = FMax(YL + 2, X(22));
	HeaderY = C.ClipY * 0.52;
	Top = HeaderY - X(6);
	if ( SelfPhase != 0 )
		Top = HeaderY - LineH - X(6);
	// только своя строка — панель по ней, без пустой строки под список
	Bottom = HeaderY + X(2);
	if ( n > 0 )
		Bottom = HeaderY + LineH * (n + 1) + X(6);
	// ширина по содержимому: имя слева, статус справа через небольшой зазор
	Sec = int(Prop(Own, "StimSecondsHUD"));
	if ( SelfPhase != 0 )
	{
		WL = TextW(C, H, YouText, 7, 0.9);
		WR = TextW(C, H, StimLabel(SelfPhase, Prop(Own, "StimTypeHUD"), Sec), 7, 0.9);
	}
	for ( i = 0; i < n; i++ )
	{
		WL = FMax(WL, TextW(C, H, Names[i], 7, 0.9));
		WR = FMax(WR, TextW(C, H, StimLabel(Phases[i], Types[i], Secs[i]), 7, 0.9));
	}
	W = X(6) + WL + X(20) + WR + X(12);
	if ( n > 0 )
		W = FMax(W, X(6) + TextW(C, H, StimText, 8, 0.9) + X(12));
	RX = X(8) + W - X(12);
	Panel(C, X(8), Top, W, Bottom - Top);
	Rect(C, X(8), Top + X(10), X(3), Bottom - Top - X(10), AccentColor);

	if ( SelfPhase != 0 )
	{
		PY = HeaderY - LineH;
		Text(C, YouText, X(14), PY + X(2), H.LoadFont(7), 0.9, TextColor);
		Text(C, StimLabel(SelfPhase, Prop(Own, "StimTypeHUD"), Sec), RX, PY + X(2), H.LoadFont(7), 0.9, StimColor(SelfPhase, Sec), 2);
	}
	if ( n > 0 )
	{
		Text(C, StimText, X(14), HeaderY + X(2), H.LoadFont(8), 0.9, MutedColor);
		for ( i = 0; i < n; i++ )
		{
			PY = HeaderY + LineH * (i + 1);
			Text(C, Names[i], X(14), PY + X(2), H.LoadFont(7), 0.9, TextColor);
			T = StimLabel(Phases[i], Types[i], Secs[i]);
			Text(C, T, RX, PY + X(2), H.LoadFont(7), 0.9, StimColor(Phases[i], Secs[i]), 2);
		}
	}
}

// фаза 1 — действует (тип), 2 — ослабление (WD), 3 — откат (CD)
function string StimLabel(int Phase, string StimType, int Sec)
{
	if ( Phase == 3 )
		return StimCDText @ Sec $ "s";
	if ( Phase == 2 )
		return StimWeakText @ Sec $ "s";
	if ( StimType == "3" )
		return "DSTIM" @ Sec $ "s";
	if ( StimType == "2" )
		return "HSTIM" @ Sec $ "s";
	return "STIM" @ Sec $ "s";
}

function color StimColor(int Phase, int Sec)
{
	if ( Phase == 3 )
		return MakeColor(0, 230, 230, 255);
	if ( Phase == 2 || Sec <= 10 )
		return WarnColor;
	if ( Sec <= 20 )
		return CashColor;
	return HPColor;
}

// Право: счётчики Фантома (голов, невидимость, заряды) — как в Sunrise, только у Фантома
function DrawPerkCounters(Canvas C, HUDKillingFloor H, Pawn P, KFPlayerReplicationInfo KFPRI)
{
	local bool bPhantom, bInvisible;
	local float PX, PY;
	local string Perk;

	if ( KFPRI.ClientVeteranSkill != None )
		Perk = string(KFPRI.ClientVeteranSkill.Name);
	bPhantom = Perk ~= "SRVetPhantom" || Perk ~= "SRVetPhantomHZD";
	bInvisible = PropBool(P, "bInvisible");
	if ( !bPhantom && !bInvisible )
		return;

	PX = C.ClipX - X(18) - X(104);
	PY = X(360);
	if ( bPhantom && int(Prop(KFPRI, "DecapCount")) >= 0 && Prop(KFPRI, "DecapCount") != ""
        && HealthReader != None && HealthReader.static.HasDecapCounter(KFPRI) )
	{
		Counter(C, H, Texture'IcoDecap', Prop(KFPRI, "DecapCount"), PX, PY);
		PY += X(46);
	}
	if ( bInvisible )
		Counter(C, H, Texture'IcoInvisTime', Prop(KFPRI, "InvisTimeHUD"), PX, PY);
	else
		Counter(C, H, Texture'IcoInvisCooldown', Prop(KFPRI, "InvisCooldown"), PX, PY);
	PY += X(46);
	if ( bPhantom )
		Counter(C, H, Texture'IcoInvisCharges', string(Max(0, int(Prop(KFPRI, "InvisCount")))), PX, PY);
}

function Counter(Canvas C, HUDKillingFloor H, Material Ico, string V, float PX, float PY)
{
	Panel(C, PX, PY, X(104), X(40));
	Icon(C, Ico, PX + X(8), PY + X(6), X(28));
	Text(C, V, PX + X(94), PY + X(7), H.LoadFont(4), 1.0, TextColor, 2);
}

// Низ-лево: плитка перка (большая иконка, под ней звёзды) и правее карточка (название, уровень,
// престиж, полоса до уровня; ниже здоровье, броня, вес). Перк сервера выключен патчем Masters.u.
function DrawVitals(Canvas C, HUDKillingFloor H, Pawn P, KFPlayerReplicationInfo KFPRI)
{
	local float PX, PY, W, Armor, ArmorMax, Wt, WtMax, NumW;
	local KFHumanPawn KH;
	local color HPCol;
	local int Regen;

	PY = C.ClipY - X(8) - X(112);
	Panel(C, X(8), PY, X(92), X(112));
	PX = X(8) + X(92) + X(6);
	W = X(320);
	Panel(C, PX, PY, W, X(112));

	DrawPerk(C, H, KFPRI, PX, PY, W);

	if ( xPawn(P) != None )
	{
		Armor = xPawn(P).ShieldStrength;
		ArmorMax = xPawn(P).ShieldStrengthMax;
	}
	ArmorMax = FMax(FMax(100, ArmorMax), Armor);
	KH = KFHumanPawn(P);
	if ( KH != None )
	{
		Wt = KH.CurrentWeight;
		WtMax = KH.MaxCarryWeight;
	}
	// место под цифры — по самому длинному числу (перелечка «234 / 100» и т.п.), полосы одной длины
	Regen = Max(0, WidgetValue(H, "HealthRegenDigits"));
	NumW = NumWidth(C, H, P.Health, " / " $ int(P.HealthMax));
	if ( Regen > 0 )
		NumW += TextW(C, H, "+" $ Regen, 7, 0.9) + X(8);
	NumW = FMax(X(94), NumW);
	NumW = FMax(NumW, NumWidth(C, H, int(Armor), " / " $ int(ArmorMax)));
	if ( KH != None )
		NumW = FMax(NumW, NumWidth(C, H, int(Wt), " / " $ int(WtMax) @ "кг"));
	NumW += X(14);

	// здоровье: больше половины — зелёное, до четверти — жёлтое, меньше — красное;
	// перелечка выше максимума (суперсшприц медика, до ~250) — фиолетовое
	HPCol = HPColor;
	if ( P.Health > P.HealthMax )
		HPCol = OverColor;
	else if ( P.Health < P.HealthMax * 0.25 )
		HPCol = WarnColor;
	else if ( P.Health < P.HealthMax * 0.5 )
		HPCol = CashColor;
	EcgRow(C, H, PX + X(12), PY + X(44), W - X(24), P.Health, P.HealthMax, HPCol, NumW);
	VitalRow(C, H, Texture'IcoArmor', PX + X(12), PY + X(66), W - X(24), Armor, ArmorMax, ArmorColor, NumW);

	if ( KH != None )
	{
		Icon(C, Texture'IcoWeight', PX + X(12), PY + X(88), X(20));
		Bar(C, PX + X(42), PY + X(97), W - X(24) - X(30) - NumW, X(5), Wt / FMax(1, WtMax), MutedColor);
		Text(C, int(Wt), PX + W - X(12) - TextW(C, H, " / " $ int(WtMax) @ "кг", 7, 0.9), PY + X(89), H.LoadFont(6), 1.0, TextColor, 2);
		Text(C, " / " $ int(WtMax) @ "кг", PX + W - X(12), PY + X(91), H.LoadFont(7), 0.9, MutedColor, 2);
	}
}

// ширина «число / максимум» в шрифтах VitalRow
function float NumWidth(Canvas C, HUDKillingFloor H, coerce string V, string Tail)
{
	return TextW(C, H, V, 6, 1.0) + TextW(C, H, Tail, 7, 0.9);
}

function DrawPerk(Canvas C, HUDKillingFloor H, KFPlayerReplicationInfo KFPRI, float PX, float PY, float W)
{
	local class<KFVeterancyTypes> V;
	local int Lvl, Prestige, Stars, Idx, i;
	local float NX, NW, RX, Prog;
	local string PName;
	local color Col;
	local Material SM;

	V = KFPRI.ClientVeteranSkill;
	if ( V == None )
		return;
	// Defer DynamicLoadObject-heavy perk art loading out of PostRender (heap-stability).
	if ( V != CachedVet )
		bPerkLoadPending = true;
	Lvl = KFPRI.ClientVeteranSkillLevel;
	Prestige = int(Prop(KFPRI, "PrestigeLevel"));
	// выбор ступени — как SEVeterancyCore.PreDrawPerk
	if ( Prestige >= 250 )
		Stars = PerkTier(Prestige, true, Idx);
	else
		Stars = PerkTier(Lvl, false, Idx);
	if ( Prestige >= 250 )
		Stars = 0;

	// плитка слева от карточки (X(8)..X(100)): иконка X(66) в цвете ступени, под ней звёзды
	if ( V == CachedVet && Idx < PerkTiers && PerkIcon[Idx] != None && PerkIcon[Idx].MaterialUSize() > 0 )
	{
		C.DrawColor = PerkTint[Idx];
		C.SetPos(X(8) + X(13), PY + X(10));
		C.DrawTile(PerkIcon[Idx], X(66), X(66), 0, 0, PerkIcon[Idx].MaterialUSize(), PerkIcon[Idx].MaterialVSize());
	}
	else if ( V.default.OnHUDIcon != None )
		Icon(C, V.default.OnHUDIcon, X(8) + X(13), PY + X(10), X(66));
	// звёзды ступени копятся под иконкой (автор: не после названия)
	if ( V == CachedVet && Idx < PerkTiers && PerkStar[Idx] != None && PerkStar[Idx].MaterialUSize() > 0 )
		for ( i = 0; i < Stars; i++ )
		{
			C.DrawColor = TierColor(Idx);
			C.SetPos(X(8) + X(46) - Stars * X(15) / 2 + i * X(15), PY + X(86));
			C.DrawTile(PerkStar[Idx], X(14), X(14), 0, 0, PerkStar[Idx].MaterialUSize(), PerkStar[Idx].MaterialVSize());
		}
	NX = PX + X(12);
	PName = PerkName(V);
	Text(C, PName, NX, PY + X(4), H.LoadFont(5), 1.0, TextColor);
	// справа: престиж — значок (звезда в цвете престижа + число, влезает и 250),
	// левее — уровень в цвете ступени (Green…Elite, как иконка перка)
	RX = PX + W - X(12);
	if ( Prestige > 0 )
	{
		Col = PrestigeColor(Prestige);
		NW = TextW(C, H, string(Prestige), 6, 1.0);
		Rect(C, RX - NW - X(30), PY + X(5), NW + X(30), X(21), MakeColor(Col.R, Col.G, Col.B, 45));
		Rect(C, RX - NW - X(30), PY + X(24), NW + X(30), X(2), Col);
		SM = PerkStar[7];
		if ( SM == None )
			SM = Texture'ModernHUD.BRIcoStar';
		if ( SM != None && SM.MaterialUSize() > 0 )
		{
			C.DrawColor = Col;
			C.SetPos(RX - NW - X(26), PY + X(7));
			C.DrawTile(SM, X(16), X(16), 0, 0, SM.MaterialUSize(), SM.MaterialVSize());
		}
		Text(C, Prestige, RX - X(5), PY + X(5), H.LoadFont(6), 1.0, Col, 2);
		RX -= NW + X(30) + X(10);
	}
	RX -= Text(C, Lvl, RX, PY + X(4), H.LoadFont(5), 1.0, TierColor(Idx), 2) + X(4);
	Text(C, LevelText, RX, PY + X(9), H.LoadFont(8), 0.9, MutedColor, 2);
	// полоса до следующего уровня (считает худ сервера раз в 3 с)
	if ( ProgressMatches(KFPRI) && HealthReader != None && HealthReader.static.HasLevelProgress(H, KFPRI) )
	{
		Prog = float(Prop(H, "VisualProgressBar"));
		if ( Prog <= 0 )
			Prog = float(Prop(H, "LevelProgressBar"));
		SignalBar(C, NX, PY + X(39), PX + W - X(12) - NX, Prog);
	}
}

// Полоса до уровня ячейками: 12 одинаковых ячеек в ряд заполняются слева направо.
// Цвет по месту ячейки: зелёный -> жёлтый -> красный (последние, перед прокачкой, красные).
// Ячейка, в которой сейчас прогресс, заполнена частично по ширине. PY — нижний край ряда.
function SignalBar(Canvas C, float PX, float PY, float W, float Frac)
{
	local int i, N;
	local float Gap, CW, CH, Part, K;
	local color Col, Track;

	N = 12;
	Gap = X(3);
	CH = X(7);
	CW = (W - Gap * (N - 1)) / N;
	Frac = FClamp(Frac, 0, 1);
	Track = TextColor;
	Track.A = 22;
	for ( i = 0; i < N; i++ )
	{
		K = float(i) / (N - 1);
		if ( K < 0.5 )   // зелёный (79,209,107) -> жёлтый (240,200,70)
			Col = MakeColor(byte(79 + (240 - 79) * K * 2), byte(209 + (200 - 209) * K * 2), byte(107 + (70 - 107) * K * 2), 255);
		else             // жёлтый -> красный (240,70,60)
			Col = MakeColor(240, byte(200 + (70 - 200) * (K - 0.5) * 2), byte(70 + (60 - 70) * (K - 0.5) * 2), 255);
		Rect(C, PX + i * (CW + Gap), PY - CH, CW, CH, Track);
		Part = FClamp(Frac * N - i, 0, 1);
		if ( Part > 0 )
			Rect(C, PX + i * (CW + Gap), PY - CH, CW * Part, CH, Col);
	}
}

// ступень по уровню: 0..5 → 0, 6..10 → 1, … 36..39 → 7, 40+ → 8 (престиж 250+ → 9). Возвращает число звёзд.
function int PerkTier(int L, bool bPrestige, out int Idx)
{
	if ( L < 6 )
	{
		Idx = 0;
		return L;
	}
	if ( L <= 39 )
	{
		Idx = (L - 1) / 5;
		return L - Idx * 5;
	}
	Idx = 8;
	if ( bPrestige )
		Idx = 9;
	return 0;
}

// цвет ступени перка — как цвет его иконки (Green, Orange, Blue, Purple, Red, Silver, Dark, Gold, Master, Elite)
function color TierColor(int Idx)
{
	switch ( Idx )
	{
		case 0: return MakeColor(90, 220, 100, 255);
		case 1: return MakeColor(255, 160, 50, 255);
		case 2: return MakeColor(70, 150, 255, 255);
		case 3: return MakeColor(180, 110, 255, 255);
		case 4: return MakeColor(255, 75, 70, 255);
		case 5: return MakeColor(210, 215, 225, 255);
		case 6: return MakeColor(150, 150, 165, 255);
		case 7: return MakeColor(255, 205, 70, 255);
		case 8: return MakeColor(255, 120, 210, 255);
		case 9: return MakeColor(255, 90, 90, 255);
	}
	return TextColor;
}

// цвет номера престижа по десяткам (Sunrise DrawHudPassA: PrestigeLevel / 25)
function color PrestigeColor(int P)
{
	switch ( P / 25 )
	{
		case 0: return MakeColor(0, 255, 0, 255);
		case 1: return MakeColor(255, 165, 0, 255);
		case 2: return MakeColor(0, 100, 255, 255);
		case 3: return MakeColor(160, 32, 240, 255);
		case 4: return MakeColor(255, 0, 0, 255);
		case 5: return MakeColor(192, 192, 192, 255);
		case 6: return MakeColor(130, 130, 140, 255);   // у сервера 50,50,50 — на стекле не читается
		case 7: return MakeColor(0, 191, 255, 255);
		case 8: return MakeColor(190, 255, 0, 255);
		case 9: return MakeColor(255, 215, 0, 255);
	}
	return TextColor;
}

function string PerkName(class<KFVeterancyTypes> V)
{
	local int i, k;
	local string Cls;

	if ( V.default.VeterancyName != "" )
		return V.default.VeterancyName;
	Cls = string(V.Name);
	for ( i = 0; i < PerkNames.Length; i++ )
	{
		k = InStr(PerkNames[i], "=");
		if ( k > 0 && InStr(Cls, Left(PerkNames[i], k)) >= 0 )
			return Mid(PerkNames[i], k + 1);
	}
	return Cls;
}

// Иконки ступеней: Masters_perk_T.Icons.Perk_<База>_<Цвет>, звёзды — Stars.Hud_Perk_Star_<Цвет>
// (так у всех перков в DrawPerkInfo Masters.u, цвет RGBA везде белый). База — из PerkTex.
// Раньше читали командой «get <класс> DrawPerkInfo»: её буфер 1024 символа, таблица длиннее — игра падала.
function LoadPerkInfo(class<KFVeterancyTypes> V)
{
	local int i, k;
	local string Cls, Base;
	local Material M;
	local bool bMissing;

	CachedVet = V;
	bPerkLoadPending = false;
	PerkTiers = 0;
	for ( i = 0; i < 10; i++ )
	{
		PerkIcon[i] = None;
		PerkStar[i] = None;
		PerkTint[i] = MakeColor(255, 255, 255, 255);
	}
	if ( V == None )
		return;
	Cls = string(V.Name);
	for ( i = 0; i < PerkTex.Length && Base == ""; i++ )
	{
		k = InStr(PerkTex[i], "=");
		if ( k > 0 && InStr(Cls, Left(PerkTex[i], k)) >= 0 )
			Base = Mid(PerkTex[i], k + 1);
	}
	if ( Base == "" )
	{
		Log("ModernHUD: perk" @ Cls @ "default icon (no PerkTex mapping)");
		return;
	}
	// Called only by UpdatePerkArt in Tick. Texture imports are lazy: FindObject
	// alone cannot load the first tier. Retain the references once loaded.
	for ( i = 0; i < 10 && i < PerkColors.Length; i++ )
	{
		M = Texture(DynamicLoadObject("ModernHUD.MHP_" $ Base $ "_" $ PerkColors[i], class'Texture', true));
		PerkIcon[i] = M;
		if ( M == None )
			bMissing = true;
		PerkTint[i] = MakeColor(255, 255, 255, 255);
		PerkStar[i] = Texture'ModernHUD.BRIcoStar';
	}
	bPerkLoadPending = bMissing;
	PerkTiers = 10;
	Log("ModernHUD: perk" @ Cls @ "tier art" @ Base @ PerkIcon[0]);
}

function VitalRow(Canvas C, HUDKillingFloor H, Material Ico, float PX, float PY, float W, float V, float VMax, color Col, float NumW)
{
	// полоса заканчивается перед числом (число справа, NumW — место под самое длинное число)
	Icon(C, Ico, PX, PY, X(20));
	Bar(C, PX + X(30), PY + X(3), W - X(30) - NumW, X(16), V / FMax(1, VMax), Col);
	Text(C, int(V), PX + W - TextW(C, H, " / " $ int(VMax), 7, 0.9), PY + X(1), H.LoadFont(6), 1.0, TextColor, 2);
	Text(C, " / " $ int(VMax), PX + W, PY + X(3), H.LoadFont(7), 0.9, MutedColor, 2);
}

// Здоровье пульсом (заказ автора 02.11, демка mockup\vitals_demo.html): вместо полосы — бегущая кардиограмма
// цвета здоровья. MHEcg — один удар на 256 px, рисуем повтором по U со сдвигом EcgPhase; 16 кусков с растущей
// альфой — хвост слева гаснет, справа ярко. Чем меньше здоровья, тем чаще удары. Время — Level.TimeSeconds
// (в зед-тайме пульс замедляется вместе с игрой).
function EcgRow(Canvas C, HUDKillingFloor H, float PX, float PY, float W, float V, float VMax, color Col, float NumW)
{
	local float EX, EW, EH, BeatW, Rate, Now, SW, U;
	local int i, N, Regen;
	local float RegenRight;

	Icon(C, Texture'IcoHealth', PX, PY, X(20));
	EX = PX + X(30);
	EW = W - X(30) - NumW;
	EH = X(24);
	Now = ViewportOwner.Actor.Level.TimeSeconds;
	Rate = 72;
	if ( V < VMax * 0.25 )
		Rate = 140;
	else if ( V < VMax * 0.5 )
		Rate = 100;
	if ( Now > EcgT && Now - EcgT < 1 )
		EcgPhase += (Now - EcgT) * Rate / 60;
	EcgT = Now;
	EcgPhase -= int(EcgPhase);
	if ( V <= 0 )
		Rect(C, EX, PY + X(10), EW, X(2), MakeColor(Col.R, Col.G, Col.B, 120));
	else
	{
		BeatW = X(64);
		N = 16;
		SW = EW / N;
		for ( i = 0; i < N; i++ )
		{
			// лента едет влево: в точке x экрана — фаза x / BeatW + EcgPhase
			U = (i * SW / BeatW + EcgPhase) * 256;
			U -= int(U / 256) * 256;
			C.DrawColor = Col;
			C.DrawColor.A = byte(255 * ((i + 1.0) / N) ** 1.4);
			C.SetPos(EX + i * SW, PY + X(10) - EH / 2);
			C.DrawTile(Texture'MHEcg', SW, EH, U, 0, SW / BeatW * 256, 64);
		}
	}
	Regen = Max(0, WidgetValue(H, "HealthRegenDigits"));
	if ( Regen > 0 )
	{
		RegenRight = PX + W - TextW(C, H, " / " $ int(VMax), 7, 0.9) - TextW(C, H, string(int(V)), 6, 1.0) - X(8);
		Text(C, "+" $ Regen, RegenRight, PY + X(3), H.LoadFont(7), 0.9, HPColor, 2);
	}
	Text(C, int(V), PX + W - TextW(C, H, " / " $ int(VMax), 7, 0.9), PY + X(1), H.LoadFont(6), 1.0, TextColor, 2);
	Text(C, " / " $ int(VMax), PX + W, PY + X(3), H.LoadFont(7), 0.9, MutedColor, 2);
}

// Кольцо зед-тайма рядом с панелью здоровья (у Sunrise это третий бокс, виден всегда)
function DrawZedTime(Canvas C, HUDKillingFloor H)
{
	local int V;
	local float CX, CY;

	if ( Prop(ViewportOwner.Actor.PlayerReplicationInfo, "ZedTimeCharge") == "" )
		return;
	V = int(float(Prop(ViewportOwner.Actor.PlayerReplicationInfo, "ZedTimeCharge")));
	CX = X(8) + X(92) + X(6) + X(320) + X(56);
	CY = C.ClipY - X(14) - X(46);
	C.DrawColor = PanelColor;
	C.DrawColor.A = PanelAlpha;
	C.SetPos(CX - X(46), CY - X(46));
	C.DrawTile(Texture'MHDisc', X(92), X(92), 0, 0, 128, 128);
	Ring(C, Texture'MHArc', CX, CY, X(92), 1.0, MakeColor(255, 255, 255, 26));
	Ring(C, Texture'MHArc', CX, CY, X(92), FClamp(V / 100.0, 0, 1), AccentColor);
	Icon(C, Texture'IcoZedTime', CX - X(11), CY - X(28), X(22));
	Text(C, V, CX, CY - X(4), H.LoadFont(4), 1.0, TextColor, 1);
}

// Низ по центру: заметность в невидимости (Sunrise DrawSpottedBar: InvisAlarmLevelHUD / InvisAlarmLimitHUD)
// и выносливость берсерка (DrawStaminaBar: Stamina / StaminaMax, пока не полная). У сервера обе выключены
// патчем Masters.u. Если показаны обе, выносливость — над заметностью.
function DrawGauges(Canvas C, HUDKillingFloor H, Pawn P, KFPlayerReplicationInfo KFPRI)
{
	local float PY, Frac, St, StMax;
	local color Col;

	PY = C.ClipY - X(14) - X(34);
	if ( PropBool(P, "bInvisible") )
	{
		Frac = float(Prop(KFPRI, "InvisAlarmLevelHUD")) / FMax(1, float(Prop(KFPRI, "InvisAlarmLimitHUD")));
		Col = AccentColor;
		if ( Frac >= 0.8 )
			Col = WarnColor;
		else if ( Frac >= 0.5 )
			Col = CashColor;
		Gauge(C, H, SpottedText, Frac, Col, PY);
		PY -= X(42);
	}
	St = float(Prop(KFPRI, "Stamina"));
	StMax = float(Prop(KFPRI, "StaminaMax"));
	// Match the server condition; no local last-perk heuristic.
	if ( StMax > 0 && St < StMax )
	{
		Frac = St / StMax;
		Col = HPColor;
		if ( Frac < 0.25 )
			Col = WarnColor;
		else if ( Frac < 0.5 )
			Col = CashColor;
		// как у Sunrise: чем полнее, тем прозрачнее (у него альфа = 1 - доля)
		Gauge(C, H, StaminaText, Frac, Col, PY, FClamp(1.6 * (1 - Frac), 0.05, 1));
	}
}

// стеклянная полоса по центру: подпись слева, проценты справа, полоса снизу
function Gauge(Canvas C, HUDKillingFloor H, string Label, float Frac, color Col, float PY, optional float A)
{
	local float W, PX;
	local color Muted;

	if ( A <= 0 )
		A = 1;
	Frac = FClamp(Frac, 0, 1);
	W = X(260);
	PX = C.ClipX / 2 - W / 2;
	Col.A = byte(255 * A);
	Muted = MutedColor;
	Muted.A = byte(255 * A);
	Panel(C, PX, PY, W, X(34), A);
	Rect(C, PX, PY + X(8), X(3), X(18), Col);
	Text(C, Label, PX + X(14), PY + X(5), H.LoadFont(8), 0.85, Muted);
	Text(C, int(Frac * 100) $ "%", PX + W - X(12), PY + X(3), H.LoadFont(7), 0.9, Col, 2);
	Bar(C, PX + X(14), PY + X(22), W - X(26), X(6), Frac, Col);
}

// Низ-право: деньги и панель оружия. Всё про оружие — в одной панели; ширина по содержимому
// (раскладка — WeaponBody).
function DrawWeapon(Canvas C, HUDKillingFloor H, Pawn P, KFPlayerReplicationInfo KFPRI, KFGameReplicationInfo GRI)
{
	local float PX, PY, W, CashW, HT;
	local float T, A;

	HT = X(58);
	if ( HasAmmoRow(P) )
		HT += X(58);
	PY = C.ClipY - X(14) - HT;

	// деньги
	if ( GRI == None || GRI.bHUDShowCash )
	{
		CashW = FMax(X(150), X(48) + TextW(C, H, string(int(KFPRI.Score)), 3, 1.0) + X(12));
		Panel(C, C.ClipX - X(16) - CashW, PY - X(46), CashW, X(38));
		Icon(C, Texture'IcoCash', C.ClipX - X(16) - CashW + X(10), PY - X(41), X(28));
		Text(C, int(KFPRI.Score), C.ClipX - X(28), PY - X(42), H.LoadFont(3), 1.0, CashColor, 2);
	}

	// ширина по содержимому (автор: «сколько пустого места — пусть сужается»): первый проход только меряет
	bMeasure = true;
	W = WeaponBody(C, H, P, KFPRI, 0, PY, X(400));
	bMeasure = false;
	W = FMax(X(160), W + X(28));
	PX = C.ClipX - X(16) - W;
	Panel(C, PX, PY, W, HT);
	WeaponBody(C, H, P, KFPRI, PX, PY, W);

	// быстрое лечение (Q), как у сервера: только когда шприц НЕ в руках (иначе его заряд уже в панели),
	// QuickSyringeDisplayTime секунд с появлением и затуханием
	if ( H.bDisplayQuickSyringe && ( P.Weapon == None || InStr(string(P.Weapon.Class.Name), "Syringe") < 0 ) )
	{
		T = ViewportOwner.Actor.Level.TimeSeconds - H.QuickSyringeStartTime;
		if ( T < H.QuickSyringeDisplayTime )
		{
			A = 1.0;
			if ( T < H.QuickSyringeFadeInTime )
				A = T / FMax(0.01, H.QuickSyringeFadeInTime);
			else if ( T > H.QuickSyringeDisplayTime - H.QuickSyringeFadeOutTime )
				A = (H.QuickSyringeDisplayTime - T) / FMax(0.01, H.QuickSyringeFadeOutTime);
			A = FClamp(A, 0.01, 1);
			Panel(C, PX, PY - X(46), X(120), X(38), A);
			C.SetDrawColor(255, 255, 255, byte(255 * A));
			C.SetPos(PX + X(10), PY - X(41));
			C.DrawTile(Texture'IcoSyringe', X(26), X(26), 0, 0, 64, 64);
			Text(C, H.QuickSyringeDigits.Value $ "%", PX + X(110), PY - X(40), H.LoadFont(4), 1.0,
				MakeColor(TextColor.R, TextColor.G, TextColor.B, byte(Max(1, 255 * A))), 2);
		}
	}
}

// Худ Sunrise без патча Masters.u (автор: «вшить в мод, чтобы не запускать сторожа»).
// HUDKillingFloor.PostRender рисует DrawHUD только при !PawnOwner.bHideRegularHUD — флаг клиентский, ставим его
// своей пешке каждый кадр, пока рисуется наш худ. При Tab таблица вызывается отдельно,
// без возврата старого DrawHUD. Чат и голосование вне DrawHUD остаются серверными.
function bool RestoreScoreFlag()
{
	local bool Restored;

	if ( bScoreFlagHidden && ScoreFlagHUD != None && !ScoreFlagHUD.bDeleteMe )
	{
		ScoreFlagHUD.bShowScoreBoard = true;
		Restored = true;
	}
	bScoreFlagHidden = false;
	ScoreFlagHUD = None;
	return Restored;
}

function DrawTab(Canvas C, HUDKillingFloor H, PlayerController PC, bool bOwnScores)
{
	local KFPlayerReplicationInfo PRI;
	local Pawn P;
	local float PY;

	C.Reset();
	C.Style = 5;
	S = C.ClipY / 768.0;
	PRI = KFPlayerReplicationInfo(PC.PlayerReplicationInfo);
	P = PC.Pawn;
	if ( PRI != None )
	{
		DrawXP(C, H, PRI, X(8), X(8), true);
		if ( bOwnScores )
		{
			if ( P != None && P.Health > 0 && !PRI.bOnlySpectator )
			{
				// Sunrise calculates LevelProgressBar inside DrawHudPassA, every 3s.
				// Keep that calculation while replacing all of its visible artwork.
				CalculateHUD(C, H);
				C.Reset();
				C.Style = 5;
				DrawVitals(C, H, P, PRI);
			}
			else if ( PRI.ClientVeteranSkill != None )
			{
				PY = C.ClipY - X(120);
				Panel(C, X(8), PY, X(92), X(112));
				Panel(C, X(106), PY, X(320), X(44));
				DrawPerk(C, H, PRI, X(106), PY, X(320));
			}
		}
	}
	if ( bOwnScores && H.ScoreBoard != None )
	{
		if ( ScoreLook == None )
			ScoreLook = new class'MHScoreLook';
		C.Reset();
		ScoreLook.Draw(C, H.ScoreBoard);
	}
	C.Reset();
}

function HideByFlag(HUDKillingFloor H)
{
	local Pawn P, ViewPawn;

	P = H.PlayerOwner.Pawn;
	if ( P == None || P.Health <= 0 || H.PlayerOwner.IsDead()
		|| H.PlayerOwner.IsSpectating()
		|| (H.PlayerOwner.PlayerReplicationInfo != None && H.PlayerOwner.PlayerReplicationInfo.bOnlySpectator) )
	{
		HideNativeWave(H);
		return;
	}
	// HUD.LinkActors prefers a living ViewTarget to the controller's pawn.
	ViewPawn = Pawn(H.PlayerOwner.ViewTarget);
	if ( ViewPawn != None && ViewPawn != P && ViewPawn.Health > 0 )
		return;
	if ( VisionPass == None || VisionPass.bDeleteMe )
		VisionPass = H.Spawn(class'MHVisionPass', H);
	if ( VisionPass == None )
		return;
	FlagPawnName = P.Name;
	FlagPawnMap = P.Level.Outer.Name;
	SavedPawnHide = P.bHideRegularHUD;
	P.bHideRegularHUD = true;
	bFlagHidden = true;
}

function HideNativeWave(HUDKillingFloor H)
{
	if ( H.KFGRI != None )
	{
		SavedGRI = H.KFGRI;
		H.KFGRI = None;
	}
}

// Что делал DrawHUD сервера и что нам нужно (раз он пропущен):
//  невидимо (ColorModulate.W = 0) — UpdateHUD и DrawHudPassA: там сервер считает патроны, гранаты, полосу уровня
//    (их числа мы показываем), DrawKFHUDTextElements — ставит 3D-стрелку к магазину (круг и цифры не видны);
//  видимо — индикаторы урона, ники и здоровье над союзниками, затемнение/портрет (DrawHudPassC),
//    записки, сообщения о подборе (DisplayLocalMessages).
// Retain native calculations without running the hidden weapon selector too.
function bool ProgressMatches(KFPlayerReplicationInfo PRI)
{
	return PRI != None && ProgressVet != None && ProgressVet == PRI.ClientVeteranSkill
		&& ProgressLevel == PRI.ClientVeteranSkillLevel
		&& ProgressPrestige == int(Prop(PRI, "PrestigeLevel"));
}

function CalculateHUD(Canvas C, HUDKillingFloor H)
{
	local Plane OldMod;
	local bool OldDisplay, OldFading;
	local KFPlayerReplicationInfo PRI;

	PRI = KFPlayerReplicationInfo(H.PlayerOwner.PlayerReplicationInfo);
	if ( H.IsA('SRHUDKillingFloor') && PRI != None && !ProgressMatches(PRI) )
	{
		ProgressVet = PRI.ClientVeteranSkill;
		ProgressLevel = PRI.ClientVeteranSkillLevel;
		ProgressPrestige = int(Prop(PRI, "PrestigeLevel"));
		H.SetPropertyText("NextLevelTimer", "-1");
		H.SetPropertyText("LevelProgressBar", "0");
		H.SetPropertyText("VisualProgressBar", "0");
	}

	OldMod = C.ColorModulate;
	OldDisplay = H.bDisplayInventory;
	OldFading = H.bInventoryFadingOut;
	H.bDisplayInventory = false;
	H.bInventoryFadingOut = false;
	C.ColorModulate.W = 0;
	H.UpdateHUD();
	class'MHNativeHUD'.static.Alpha(H);
	H.DrawHudPassA(C);
	C.ColorModulate = OldMod;
	H.bDisplayInventory = OldDisplay;
	H.bInventoryFadingOut = OldFading;
}

function ServerPass(Canvas C, HUDKillingFloor H, PlayerController PC)
{
	local Plane OldMod;
	local vector CamPos, ViewDir, ScreenPos;
	local rotator CamRot;
	local KFPawn B;
	local bool OldPortrait;

	if ( H.FontsPrecached < 2 )
		H.PrecacheFonts(C);
	if ( HealthReader != None )
		HealthReader.static.PrepareHUD(H);
	C.Reset();
	C.ColorModulate.W = H.HudOpacity / 255.0;
	if ( H.bShowTargeting )
		H.DrawTargeting(C);
	CalculateHUD(C, H);
	OldMod = C.ColorModulate;
	C.ColorModulate.W = 0;
	H.DrawKFHUDTextElements(C);
	C.ColorModulate = OldMod;
	C.Reset();
	C.Style = 5;
	H.DrawDoorHealthBars(C);
	if ( HealthReader != None )
		HealthReader.static.Draw(PC.PlayerReplicationInfo, C);
	C.GetCameraLocation(CamPos, CamRot);
	ViewDir = vector(CamRot);
	foreach H.VisibleCollidingActors(class'KFPawn', B, 0.5 * H.HealthBarCutoffDist, CamPos)
	{
		B.bNoTeamBeacon = true;
		if ( B != PC.Pawn && B.PlayerReplicationInfo != None && B.Health > 0 && (Normal(B.Location - CamPos) dot ViewDir) > 0.8 )
		{
			ScreenPos = C.WorldToScreen(B.Location + vect(0, 0, 1.95) * B.CollisionHeight);
			if ( ScreenPos.X >= 0 && ScreenPos.Y >= 0 && ScreenPos.X <= C.ClipX && ScreenPos.Y <= C.ClipY )
				H.DrawPlayerInfo(C, B, ScreenPos.X, ScreenPos.Y);
		}
	}
	OldPortrait = H.bShowPortrait;
	H.bShowPortrait = false;
	H.DrawHudPassC(C);
	H.bShowPortrait = OldPortrait;
	if ( !bWheel && (H.bDisplayInventory || H.bInventoryFadingOut) )
		H.DrawInventory(C);
	if ( KFPlayerController(PC) != None && KFPlayerController(PC).ActiveNote != None )
		KFPlayerController(PC).ActiveNote.RenderNote(C);
	class'MHNativeHUD'.static.NoStyle(H);
	H.DisplayLocalMessages(C);
	H.DrawVehicleName(C);
	class'MHNativeHUD'.static.Alpha(H);
	if ( HealthReader != None )
		HealthReader.static.DrawExtras(H, C);
	if ( H.bShowNotification )
		H.DrawPopupNotification(C);
	C.Reset();
}

// Есть ли у оружия нижний ряд (патроны или заряд %). Без него (обычное холодное) панель в одну строку.
function bool HasAmmoRow(Pawn P)
{
    if ( P == None )
        return false;
    if ( class'MHAmmoData'.static.PawnAbility(P) != 0 )
        return true;
    if ( P.Weapon == None )
        return false;
    return class'MHAmmoData'.static.WeaponCharge(P, KFPlayerReplicationInfo(P.PlayerReplicationInfo)) != 0
        || P.Weapon.GetAmmoClass(0) != None;
}

// Панель оружия (заказ автора 02.11, референс docs\ref\hud_vitals_weapon.webp):
//  верхний ряд: название оружия текстом (картинку не рисуем); справа гранаты
//    (аптечки/ящики по перку), под ними фонарь — только у оружия с фонарём;
//  нижний ряд X(58): слева подствольник (второй тип патронов) и заряд медпушки, затем значок патрона;
//    у правого края патроны в магазине крупно (бледные нули — до разрядности магазина), черта, запас,
//    под ним режим огня; у сварки/шприца/спецоружия ближнего боя — заряд % со значком вплотную.
// Числа и иконки — как у сервера (DrawHudPassA): значения его виджетов, картинки его виджетов.
function Texture GrenadeArt(KFPlayerReplicationInfo PRI)
{
	local name Perk;

	if ( PRI != None && PRI.ClientVeteranSkill != None )
		Perk = PRI.ClientVeteranSkill.Name;
	// These are the exact four classes selected by Sunrise DrawHudPassA.
	if ( Perk == 'SRVetJuggernaut' || Perk == 'SRVetJuggernautHZD' )
		return Texture'IcoAmmobox';
	if ( Perk == 'SRVetFieldMedic' || Perk == 'SRVetFieldMedicHZD' )
		return Texture'IcoMedkit';
	return Texture'IcoGrenade';
}

function float WeaponBody(Canvas C, HUDKillingFloor H, Pawn P, KFPlayerReplicationInfo KFPRI, float PX, float PY, float W)
{
	local float R, Y, CX, NW, L, GX, NX, RX;
	local KFWeapon KW;
	local string WName, Cls, Mode, Pct, Tag, Clip, Pad;
	local Material GrenadeIco, PctIco;
	local HudBase.SpriteWidget ClipW, BulletW;
	local byte bTypedBullet, Charge, Ability;
	local Material ClipM;
	local color NameCol;

	KW = KFWeapon(P.Weapon);
	Charge = class'MHAmmoData'.static.WeaponCharge(P, KFPRI);
	Ability = class'MHAmmoData'.static.PawnAbility(P);
	if ( P.Weapon != None )
	{
		WName = P.Weapon.ItemName;
		Cls = string(P.Weapon.Class.Name);
	}
	if ( Ability == 1 )
		WName = PawnPyramidText;
	else if ( Ability > 1 )
		WName = PawnTyrantText;
	R = PX + W - X(14);
	L = R - X(90);   // самый левый край содержимого (для ширины панели)

	// гранаты справа вверху: Джаггернаут — ящики патронов, Медик — аптечки (сначала они: картинка оружия встаёт
	// вплотную слева от их значка — у РГ-6 с «46» аптечек картинка налезала на значок)
	GrenadeIco = GrenadeArt(KFPRI);
	CX = R - Text(C, H.GrenadeDigits.Value, R, PY + X(15), H.LoadFont(4), 1.0, TextColor, 2);
	Icon(C, GrenadeIco, CX - X(28), PY + X(14), X(24));
	GX = FMin(R - X(54), CX - X(34));
	// фонарь под гранатами — только у оружия с фонарём
	if ( KW != None && KW.bTorchEnabled )
	{
		if ( KW.FlashLight != None && KW.FlashLight.bHasLight )
			Chip(C, H, Texture'IcoFlashOn', H.FlashlightDigits.Value $ "%", R, PY + X(40));
		else
			Chip(C, H, Texture'IcoFlashOff', H.FlashlightDigits.Value $ "%", R, PY + X(40));
	}

	// после смены режима огня (сообщение сервера скрыто) имя коротко подсвечено
	NameCol = MutedColor;
	if ( ViewportOwner.Actor.Level.TimeSeconds < ModeFlashEnd )
		NameCol = AccentColor;
	Mode = FireModeText(P.Weapon, WName);
	if ( InStr(WName, "(") > 0 )
		WName = Left(WName, InStr(WName, "("));
	// только название, без картинки оружия (автор 03.11: как в оригинале, никаких иконок оружия);
	// справа прижато к колонке гранат, длинное уходит влево и расширяет панель
	// правый край названия — по вертикальной полоске в нижнем ряду (между числом обоймы и патронами), чуть левее;
	// при этом не заходит за колонку гранат. Полоска сдвигается вместе с числом, поэтому и название «динамичное»
	NW = TextW(C, H, WName, 8, 0.9);
	RX = GX;
	if ( HasAmmoRow(P) )
		RX = FMin(GX, R - X(50) - TextW(C, H, string(H.ClipsDigits.Value), 1, 1.0));
	NX = RX - NW;
	Text(C, WName, NX, PY + X(43), H.LoadFont(8), 0.9, NameCol);
	L = FMin(L, NX);

	if ( !HasAmmoRow(P) )
		return R - L;
	// --- нижний ряд
	Y = PY + X(58);
	Rect(C, PX + X(12), Y, W - X(24), X(1), MakeColor(EdgeColor.R, EdgeColor.G, EdgeColor.B, EdgeColor.A / 2));

	if ( Ability != 0 )
	{
		CX = R - AbilityCharge(C, H, H.WelderDigits.Value, AbilityAltText, Texture'IcoBolt', R, Y);
		if ( Ability == 1 || Ability == 3 )
		{
			Tag = AbilitySprintText;
			if ( Ability == 3 )
				Tag = AbilityFatalityText;
			CX -= X(16);
			CX -= AbilityCharge(C, H, H.SyringeDigits.Value, Tag, Texture'IcoSyringe', CX, Y);
		}
		return R - FMin(L, CX);
	}
	if ( Charge == 1 )
	{
		Pct = H.WelderDigits.Value $ "%";
		Tag = TeleportText;
	}
	else if ( Charge == 2 )
	{
		Pct = H.WelderDigits.Value $ "%";
		Tag = SpecialText;
	}
	else if ( Charge == 4 )
	{
		Pct = H.SyringeDigits.Value $ "%";
		PctIco = Texture'IcoSyringe';
	}
	else if ( Charge == 3 )
		Pct = H.WelderDigits.Value $ "%";
	if ( Pct != "" )
	{
		// заряд %: значок вплотную слева от числа, подпись (спецудар/телепорт) мелко под числом, как режим огня
		// под запасом (автор 02.11: слева от значка она раздувала панель)
		if ( PctIco == None )
			PctIco = Texture'IcoBolt';
		NW = Text(C, Pct, R, Y + X(4), H.LoadFont(1), 1.0, TextColor, 2);
		Icon(C, PctIco, R - NW - X(34), Y + X(11), X(28));
		CX = R - NW - X(34);
		if ( Tag != "" )
			CX = FMin(CX, R - Text(C, "[ " $ Tag $ " ]", R, Y + X(44), H.LoadFont(8), 0.9, AccentColor, 2));
		return R - FMin(L, CX);
	}

	// справа налево (автор): значок магазина, число магазинов (под ним режим огня), черта, патроны в магазине
	// крупно; слева от них — подствольник (второй тип патронов), левее всех — заряд медпушки
	// значок справа — по типу патрона (яд, заморозка, ZED, пила, пламя …), не всегда магазин
	ClipM = AmmoIcons(H, P.Weapon, ClipW, BulletW, bTypedBullet);
	if ( ClipM != None )
		Icon(C, ClipM, R - X(24), Y + X(14), X(24));
	else if ( !WIcon(C, ClipW, R - X(24), Y + X(14), X(24)) )
		Icon(C, Texture'IcoClip', R - X(24), Y + X(14), X(24));
	CX = R - X(30);
	NW = Text(C, H.ClipsDigits.Value, CX, Y + X(4), H.LoadFont(1), 1.0, TextColor, 2);
	if ( Mode != "" )
		Text(C, "[ " $ Mode $ " ]", R, Y + X(44), H.LoadFont(8), 0.9, AccentColor, 2);
	if ( !class'MHAmmoData'.static.SingleAmmoValue(H, P.Weapon) )
	{
		CX -= NW + X(12);
		Rect(C, CX, Y + X(10), X(2), X(36), MakeColor(TextColor.R, TextColor.G, TextColor.B, 120));
		CX -= X(12);
		Clip = string(H.BulletsInClipDigits.Value);
		// бледные нули до трёх цифр, как в референсе («030», «008»)
		Pad = "";
		if ( Len(Clip) < 3 )
			Pad = Left("00", 3 - Len(Clip));
		CX -= Text(C, Clip, CX, Y + X(4), H.LoadFont(1), 1.0, TextColor, 2);
		if ( Pad != "" )
			CX -= Text(C, Pad, CX, Y + X(4), H.LoadFont(1), 1.0, MakeColor(TextColor.R, TextColor.G, TextColor.B, 56), 2);
		// значок патрона — вплотную слева от числа: у огнемёта пламя, у остального оружия — патрон
		if ( !WIcon(C, BulletW, CX - X(30), Y + X(15), X(26)) )
		{
			if ( bTypedBullet == 2 )
				Icon(C, Texture'IcoFlame', CX - X(30), Y + X(15), X(26));
			else if ( bTypedBullet == 1 )
				Icon(C, Texture'IcoShell', CX - X(30), Y + X(15), X(26));
			else
				Icon(C, Texture'IcoBullets', CX - X(30), Y + X(15), X(26));
		}
		CX -= X(34);
	}
	else
		CX -= NW + X(12);
	// Второй боеприпас: тип его режима, а не общий M79 для огня, яда и заморозки.
	if ( KW != None && KW.bHasSecondaryAmmo )
	{
		CX -= X(10) + Text(C, H.SecondaryClipsDigits.Value, CX - X(10), Y + X(17), H.LoadFont(4), 1.0, TextColor, 2);
		Icon(C, SecondaryAmmoIcon(P.Weapon), CX - X(28), Y + X(16), X(24));
		CX -= X(28);
	}
	// заряд медпушки — левее подствольника
	if ( P.Weapon != None && ( P.Weapon.IsA('SRWeaponMedic') || P.Weapon.IsA('CarrotLLI') || P.Weapon.IsA('BarrierRifleLLI')
		|| P.Weapon.IsA('HRGAA12LLI') || P.Weapon.IsA('EVOproSALLI') ) && PropBool(P.Weapon, "bShowChargingBar") )
	{
		CX -= X(12) + Text(C, H.MedicGunDigits.Value $ "%", CX - X(12), Y + X(17), H.LoadFont(4), 1.0, TextColor, 2);
		Icon(C, Texture'IcoSyringe', CX - X(28), Y + X(16), X(24));
		CX -= X(28);
	}
	return R - FMin(L, CX);
}

// Мелкий значок с числом, прижат правым краем к RX.
function Chip(Canvas C, HUDKillingFloor H, Material Ico, string V, float RX, float PY)
{
	local float TW;

	TW = Text(C, V, RX, PY + X(1), H.LoadFont(7), 0.9, MutedColor, 2);
	Icon(C, Ico, RX - TW - X(24), PY - X(3), X(20));
}

// Режим огня под запасом: у РГ-6 и подобных — из названия оружия в скобках («Гранатомет РГ-6(Charge)»);
// иначе только «AUTO» (FireMode[0] без bWaitForRelease). Одиночный не подписываем — своих названий у Sunrise нет.
function string FireModeText(Weapon Wp, string WName)
{
	local int i, j;
	local WeaponFire F;

	if ( Wp == None )
		return "";
	// медицинское оружие (M7A3 и др.) стреляет только очередью, средняя кнопка — лечение: подписи режима нет
	if ( InStr(string(Wp.Class.Name), "Medic") >= 0 )
		return "";
	i = InStr(WName, "(");
	j = InStr(WName, ")");
	if ( i > 0 && j > i + 1 )
		return Caps(Mid(WName, i + 1, j - i - 1));
	// «AUTO» не пишем: у большинства оружия режима переключения нет, подпись вводила в заблуждение
	// (M7A3, автоматы). Режим — только из скобок в названии (РГ-6 (Charge) и т.п.)
	return "";
}

// Иконки патронов по типу оружия — те же условия, что в DrawHudPassA Sunrise (приведения типов = IsA):
// ракеты, болты, M79, огненная бомба, мины/ящики — одна иконка на месте магазинов;
// огнемёт — пламя и бак; дробовики — патрон; ZED/яд/заморозка — свой патрон; остальное — магазин и патроны.
// Both positions keep their original roles: reserve and loaded.
// Modern art changes only presentation; numeric values remain owned by Sunrise.
function HudBase.SpriteWidget AmmoArt(HudBase.SpriteWidget W, Texture Art)
{
	W.WidgetTexture = Art;
	W.TextureCoords.X1 = 0;
	W.TextureCoords.Y1 = 0;
	W.TextureCoords.X2 = 64;
	W.TextureCoords.Y2 = 64;
	return W;
}

// Read only standard Engine/KF fields. Optional Sunrise roots are loaded only
// for an existing Sunrise weapon; the HUD has no new compiled server dependency.
function Texture ElementAmmoIcon(Weapon W, byte Mode)
{
	local WeaponFire F;
	local class<WeaponFire> FC;
	local class<InstantFire> IFClass;
	local class<Projectile> PC;
	local class<DamageType> DT;
	local class<KFWeaponDamageType> KFDT;

	if ( W == None || Mode > 1 )
		return None;
	F = W.GetFireMode(Mode);
	if ( F != None )
	{
		PC = F.ProjectileClass;
		if ( InstantFire(F) != None )
			DT = InstantFire(F).DamageType;
	}
	else
	{
		FC = W.FireModeClass[Mode];
		if ( FC != None )
		{
			PC = FC.default.ProjectileClass;
			IFClass = class<InstantFire>(FC);
			if ( IFClass != None )
				DT = IFClass.default.DamageType;
		}
	}
	if ( PC != None )
		DT = PC.default.MyDamageType;
	if ( DT == None )
		return None;
	// A live damage class has already loaded its ancestors. Find those resident
	// classes without loading a server package from PostRender. Retry a missing
	// root when a later weapon brings its family into memory.
	if ( AmmoFreezeDamage == None )
		AmmoFreezeDamage = class<DamageType>(FindObject("Mswp.DamTypeFreezerBase", class'Class'));
	if ( AmmoPoisonDamage == None )
		AmmoPoisonDamage = class<DamageType>(FindObject("Mswp.DamTypePoisonChemist", class'Class'));
	if ( AmmoFireDamage == None )
		AmmoFireDamage = class<DamageType>(FindObject("Mswp.SRFireDamageType", class'Class'));
	if ( AmmoFreezeDamage != None && ClassIsChildOf(DT, AmmoFreezeDamage) )
		return Texture'IcoFreeze';
	if ( AmmoPoisonDamage != None && ClassIsChildOf(DT, AmmoPoisonDamage) )
		return Texture'IcoPoison';
	if ( AmmoFireDamage != None && ClassIsChildOf(DT, AmmoFireDamage) )
		return Texture'IcoFlame';
	KFDT = class<KFWeaponDamageType>(DT);
	if ( KFDT != None && KFDT.default.bDealBurningDamage )
		return Texture'IcoFlame';
	return None;
}

function Texture SecondaryAmmoIcon(Weapon W)
{
	local Texture Art;

	Art = ElementAmmoIcon(W, 1);
	if ( Art != None )
		return Art;
	return Texture'IcoM79';
}

function Material AmmoIcons(HUDKillingFloor H, Weapon W, out HudBase.SpriteWidget ClipW, out HudBase.SpriteWidget BulletW, out byte bTyped)
{
    local bool bSunrise;

    ClipW = AmmoArt(H.ClipsIcon, Texture'IcoClip');
    BulletW = AmmoArt(H.BulletsInClipIcon, Texture'IcoBullets');
    bTyped = 0;
    if ( W == None )
        return Texture'IcoClip';
    bSunrise = H.IsA('SRHUDKillingFloor');

    // Single-value HUD branches: one total/charge icon, no duplicate loaded count.
    if ( class'MHAmmoData'.static.SingleAmmoValue(H, W) )
    {
        if ( W.IsA('LAW') || W.IsA('LAWM') || W.IsA('RPG') )
            return Texture'IcoRocket';
        if ( W.IsA('Crossbow') || W.IsA('CrossbowM') || W.IsA('ForkLLI') )
            return Texture'IcoArrowhead';
        if ( W.IsA('Crossbuzzsaw') )
            return Texture'IcoSaw';
        if ( W.IsA('FireBombExplosive') )
            return Texture'IcoFirebomb';
        if ( W.IsA('PipeBombExplosive') || W.IsA('PipeBombSRExplosive') || W.IsA('PipeBombExplosiveA')
            || W.IsA('TacticalMineExplosive') || W.IsA('Selfdestruct')
            || W.IsA('AmmoBoxDTLLI') || W.IsA('RepairKitDTLLI') )
            return Texture'IcoPipebomb';
        if ( W.IsA('HuskGun') || W.IsA('HuskgunNew') || W.IsA('M79FGrenadeLauncher') )
            return Texture'IcoHusk';
        return Texture'IcoM79';
    }

    // Reserve and loaded icons are separate roles. The original widget positions
    // are reserve .853, loaded .781: never put a second snowflake over reserve.
    if ( W.IsA('FlameThrower') || (bSunrise && (W.IsA('FlameThrowerM') || W.IsA('TXM8'))) )
    {
        BulletW = AmmoArt(H.FlameIcon, Texture'IcoFlame');
        bTyped = 2;
        return Texture'IcoFlameTank';
    }
    if ( class'MHAmmoData'.static.ShellReserve(H, W) )
        return Texture'IcoShell';
    if ( (!bSunrise && W.IsA('ZEDGun')) || (bSunrise && (W.IsA('ZEDGunSR')
        || W.IsA('ZEDMKIISRWeapon') || W.IsA('TdonEelGun') || W.IsA('ArcBeamDT')
        || W.IsA('ScionSR1DT') || W.IsA('RailGun') || W.IsA('CodolFreedom'))) )
        BulletW = AmmoArt(H.BulletsInClipIcon, Texture'IcoZED');
    else if ( bSunrise && (W.IsA('BlowerThrowerSR') || W.IsA('ReptileNew')
        || W.IsA('PoisonGun') || W.IsA('HemoglobinMedGun') || W.IsA('TripleThreatDT')) )
        BulletW = AmmoArt(H.BulletsInClipIcon, Texture'IcoPoison');
    else if ( bSunrise && (W.IsA('P250SADT') || W.IsA('KVolt') || W.IsA('RailBeamGum')
        || W.IsA('A73') || W.IsA('FreezerGun') || W.IsA('KF2CryoGun')) )
        BulletW = AmmoArt(H.BulletsInClipIcon, Texture'IcoFreeze');
    return Texture'IcoClip';
}

// виджет, объявленный только в классе Sunrise: копируем его текст в свою переменную того же типа
function HudBase.SpriteWidget SRWidget(HUDKillingFloor H, string N)
{
	if ( N ~= "PoisonIcon" )
	{
		if ( PoisonW.WidgetTexture == None )
		{
			SetPropertyText("PoisonW", H.GetPropertyText(N));
			LogWidget(N, PoisonW);
		}
		return PoisonW;
	}
	if ( N ~= "FreezeIcon" )
	{
		if ( FreezeW.WidgetTexture == None )
		{
			SetPropertyText("FreezeW", H.GetPropertyText(N));
			LogWidget(N, FreezeW);
		}
		return FreezeW;
	}
	if ( FireBombW.WidgetTexture == None )
	{
		SetPropertyText("FireBombW", H.GetPropertyText(N));
		LogWidget(N, FireBombW);
	}
	return FireBombW;
}

// в лог: какую текстуру сервера и какой кусок берёт иконка (для перерисовки автором)
function LogWidget(string N, HudBase.SpriteWidget W)
{
	if ( W.WidgetTexture == None )
		return;
	Log("ModernHUD: icon" @ N @ W.WidgetTexture @ W.WidgetTexture.MaterialUSize() $ "x" $ W.WidgetTexture.MaterialVSize()
		@ "coords" @ W.TextureCoords.X1 @ W.TextureCoords.Y1 @ W.TextureCoords.X2 @ W.TextureCoords.Y2);
}

// картинка виджета сервера (его текстура и координаты), вписанная в квадрат Size
function bool WIcon(Canvas C, HudBase.SpriteWidget W, float PX, float PY, float Size)
{
	local float UL, VL, DW, DH;

	if ( W.WidgetTexture == None )
		return false;
	UL = W.TextureCoords.X2 - W.TextureCoords.X1;
	VL = W.TextureCoords.Y2 - W.TextureCoords.Y1;
	if ( UL == 0 || VL == 0 )
		return false;
	if ( bMeasure )
		return true;
	DW = Size;
	DH = Size;
	if ( Abs(UL) > Abs(VL) )
		DH = Size * Abs(VL) / Abs(UL);
	else
		DW = Size * Abs(UL) / Abs(VL);
	C.SetDrawColor(255, 255, 255, 255);
	C.SetPos(PX + (Size - DW) / 2, PY + (Size - DH) / 2);
	C.DrawTile(W.WidgetTexture, DW, DH, W.TextureCoords.X1, W.TextureCoords.Y1, UL, VL);
	return true;
}

// как Slot, но с картинкой виджета сервера (если её нет — обычная иконка магазина)
function SlotW(Canvas C, HUDKillingFloor H, HudBase.SpriteWidget W, string V, out float SX, float PY)
{
	SX += X(12);
	Rect(C, SX, PY + X(40), X(1), X(26), EdgeColor);
	SX += X(12);
	if ( !WIcon(C, W, SX, PY + X(41), X(24)) )
		Icon(C, Texture'IcoClip', SX, PY + X(41), X(24));
	SX += X(28);
	SX += Text(C, V, SX, PY + X(40), H.LoadFont(4), 1.0, TextColor);
}

// ячейка «иконка + число» с разделителем слева; SX сдвигается вправо
function Slot(Canvas C, HUDKillingFloor H, Material Ico, string V, out float SX, float PY)
{
	local color Sep;

	Sep = EdgeColor;
	SX += X(12);
	Rect(C, SX, PY + X(40), X(1), X(26), Sep);
	SX += X(12);
	Icon(C, Ico, SX, PY + X(41), X(24));
	SX += X(28);
	SX += Text(C, V, SX, PY + X(40), H.LoadFont(4), 1.0, TextColor);
}

// Меню голосовых команд (V). Рисует его KFConsole в состоянии SpeechMenuVisible; пока оно открыто,
// его SMOriginY уводим за экран (PostRender каждый кадр сначала возвращает исходное значение,
// так что без нашего худа меню снова видно). Пункты, раздел, выбор колесом — данные консоли:
// SMNameArray/SMArraySize/SMOffset (по 9 на страницу, «0» — дальше), KFSMState, HighlightRow.
function DrawVoiceMenu(Canvas C, HUDKillingFloor H)
{
	local KFConsole K;
	local int i, n, StopAt;
	local float PX, PY, W, RowH, KeyW;
	local bool bMore;
	local string Title;
	local color Col;

	K = KFConsole(ViewportOwner.Console);
	if ( K == None || !K.IsInState('SpeechMenuVisible') )
		return;
	if ( !bSMHidden )
	{
		SavedSMOriginY = K.SMOriginY;
		bSMHidden = true;
	}
	K.SMOriginY = 5.0;

	StopAt = Min(K.SMOffset + 9, K.SMArraySize);
	if ( K.SMArraySize == 10 )
		StopAt = Min(K.SMOffset + 10, K.SMArraySize);
	bMore = K.SMArraySize - K.SMOffset > 9 && K.SMArraySize != 10;
	n = StopAt - K.SMOffset;
	Title = K.SMStateName[K.KFSMState];

	RowH = X(24);
	KeyW = X(22);
	W = TextW(C, H, Title, 6, 1.0);
	for ( i = K.SMOffset; i < StopAt; i++ )
		W = FMax(W, KeyW + X(10) + TextW(C, H, K.SMNameArray[i], 6, 1.0));
	if ( bMore )
		W = FMax(W, KeyW + X(10) + TextW(C, H, VoiceMoreText, 6, 1.0));
	W = FMax(X(220), W + X(30));

	PX = X(8);
	PY = C.ClipY * 0.30;
	Panel(C, PX, PY, W, X(34) + (n + int(bMore)) * RowH + X(8));
	Rect(C, PX, PY + X(8), X(3), X(18), AccentColor);
	Text(C, Title, PX + X(14), PY + X(7), H.LoadFont(6), 1.0, AccentColor);
	Rect(C, PX + X(10), PY + X(32), W - X(20), X(1), MakeColor(EdgeColor.R, EdgeColor.G, EdgeColor.B, 60));
	PY += X(38);
	for ( i = 0; i < n + int(bMore); i++ )
	{
		if ( K.bSpeechMenuUseMouseWheel && i == K.HighlightRow )
			Rect(C, PX + X(4), PY - X(2), W - X(8), RowH, MakeColor(AccentColor.R, AccentColor.G, AccentColor.B, 45));
		// клавиша: 1..9, десятый пункт и «дальше» — 0 (как NumberToString консоли)
		Col = AccentColor;
		Col.A = 50;
		Rect(C, PX + X(12), PY, KeyW, X(19), Col);
		SetColor(C, AccentColor);
		C.SetPos(PX + X(12), PY);
		C.DrawTileStretched(Texture'MHPanelEdge', KeyW, X(19));
		Text(C, VoiceKey(K, (i + 1) % 10), PX + X(12) + KeyW / 2, PY + X(1), H.LoadFont(7), 0.9, TextColor, 1);
		if ( i < n )
			Text(C, K.SMNameArray[K.SMOffset + i], PX + X(12) + KeyW + X(10), PY, H.LoadFont(6), 1.0, TextColor);
		else
			Text(C, VoiceMoreText, PX + X(12) + KeyW + X(10), PY, H.LoadFont(6), 1.0, MutedColor);
		PY += RowH;
	}
}

// подпись клавиши пункта: цифра или буква, если в настройках включены буквы (bSpeechMenuUseLetters)
function string VoiceKey(KFConsole K, int Num)
{
	if ( K.bSpeechMenuUseLetters )
		return ViewportOwner.Actor.ConsoleCommand("LOCALIZEDKEYNAME" @ string(int(K.LetterKeys[Num])));
	return string(Num);
}

// вернуть меню голосовых команд консоли на место (каждый кадр до рисования; DrawVoiceMenu снова уберёт)
function RestoreVoiceMenu()
{
	local KFConsole K;

	if ( !bSMHidden )
		return;
	bSMHidden = false;
	if ( ViewportOwner == None )
		return;
	K = KFConsole(ViewportOwner.Console);
	if ( K != None )
		K.SMOriginY = SavedSMOriginY;
}

// Колесо выбора оружия (вместо полосы сервера). Данные — сервера: оружие KFWeapon с группами
// 1..5 в порядке, как листают NextWeapon/PrevWeapon (по группам, внутри — по инвентарю),
// выбранное — H.SelectedInventory, появление/затухание — флаги ShowInventory/HideInventory.
function TexRotator NewWheelPart(TexRotator R, Texture T, int Index, int Count)
{
	if ( T == None || Count <= 0 )
		return None;
	// Reuse an existing rotator; only allocate a slot the first time it is needed.
	if ( R == None )
	{
		R = new class'TexRotator';
		R.TexRotationType = TR_FixedRotation;
		R.UOffset = 128;
		R.VOffset = 128;
	}
	R.Material = T;
	R.Rotation.Yaw = -int(65536.0 * float(Index) / FMax(1.0, float(Count)));
	return R;
}

function ClearWheelArt()
{
	local int i;

	// Keep the rotator objects alive for reuse; drop only per-weapon state. Destroying and
	// recreating materials on every inventory-count change churns the heap on this mod stack.
	for ( i = 0; i < 32; i++ )
	{
		WheelHot[i] = 0;
		WheelItemName[i] = 'None';
	}
	WheelArtCount = 0;
	WheelLastTime = 0;
}

function bool PrepareWheel(int Count)
{
	local Texture FillT, EdgeT, ArcT, MarkT;
	local int i;

	if ( Count < 1 || Count > 32 )
		return false;
	if ( WheelArtCount == Count )
		return true;
	if ( WheelArtCount == -Count )
		return false;
	FillT = class'MHWheelArt'.static.Part("Fill", Count);
	EdgeT = class'MHWheelArt'.static.Part("Edge", Count);
	ArcT = class'MHWheelArt'.static.Part("Arc", Count);
	MarkT = class'MHWheelArt'.static.Part("Mark", 1);
	WheelCentre = class'MHWheelArt'.static.Part("Center", 1);
	if ( FillT == None || EdgeT == None || ArcT == None || MarkT == None || WheelCentre == None )
	{
		WheelArtCount = -Count;
		Log("ModernHUD: missing sector wheel art for" @ Count);
		return false;
	}
	for ( i = 0; i < Count; i++ )
	{
		WheelFill[i] = NewWheelPart(WheelFill[i], FillT, i, Count);
		WheelEdge[i] = NewWheelPart(WheelEdge[i], EdgeT, i, Count);
		WheelArc[i] = NewWheelPart(WheelArc[i], ArcT, i, Count);
		WheelMark[i] = NewWheelPart(WheelMark[i], MarkT, i, Count);
		if ( WheelFill[i] == None || WheelEdge[i] == None || WheelArc[i] == None || WheelMark[i] == None )
		{
			WheelArtCount = -Count;
			Log("ModernHUD: sector wheel build failed for" @ Count);
			return false;
		}
	}
	WheelArtCount = Count;
	Log("ModernHUD: sector wheel ready, slots=" $ Count);
	return true;
}

// Materials are prepared in Tick, never inside the canvas render pass.
function UpdateWheelArt(Pawn P)
{
	local Inventory Inv;
	local int Count, Guard;

	for ( Inv = P.Inventory; Inv != None && Guard < 200; Inv = Inv.Inventory )
	{
		Guard++;
		if ( !Inv.bDeleteMe && KFWeapon(Inv) != None && Inv.InventoryGroup >= 1 && Inv.InventoryGroup <= 5 && Count < 32 )
			Count++;
	}
	if ( Count > 0 )
		PrepareWheel(Count);
}

function WheelPart(Canvas C, Material M, float CX, float CY, float R, color Col)
{
	if ( M == None )
		return;
	C.DrawColor = Col;
	C.SetPos(CX - R, CY - R);
	C.DrawTile(M, 2 * R, 2 * R, 0, 0, 256, 256);
}

function DrawWheel(Canvas C, HUDKillingFloor H, Pawn P)
{
	local Inventory Inv;
	local KFWeapon W[32], KW;
	local int n, g, i, Sel, Guard, Pass;
	local float A, Now, DT, Target, CX, CY, RO, RS, R0, Ang, SX, SY, IW, IH, Radius, Push, Hot;
	local Material M;
	local color Col;
	local string Nm, L1, L2;

	Now = ViewportOwner.Actor.Level.TimeSeconds;
	if ( H.bDisplayInventory )
		A = FClamp((Now - H.InventoryFadeStartTime) / FMax(0.01, H.InventoryFadeTime), 0, 1);
	else if ( H.bInventoryFadingOut )
		A = 1.0 - FClamp((Now - H.InventoryFadeStartTime) / FMax(0.01, H.InventoryFadeTime), 0, 1);
	if ( A <= 0 )
	{
		if ( H.bInventoryFadingOut && Now >= H.InventoryFadeStartTime + H.InventoryFadeTime )
			H.bInventoryFadingOut = false;
		return;
	}
	A = A * A * (3.0 - 2.0 * A);
	Sel = -1;
	// Preserve the stock group/inventory ordering and SelectedInventory source.
	for ( g = 1; g <= 5; g++ )
	{
		Guard = 0;
		for ( Inv = P.Inventory; Inv != None && Guard < 200; Inv = Inv.Inventory )
		{
			Guard++;
			KW = KFWeapon(Inv);
			if ( KW != None && !KW.bDeleteMe && Inv.InventoryGroup == g && n < 32 )
			{
				if ( Inv == H.SelectedInventory )
					Sel = n;
				W[n++] = KW;
			}
		}
	}
	if ( n == 0 )
		return;
	if ( WheelArtCount != n )
	{
		H.DrawInventory(C);
		return;
	}
	if ( Sel < 0 )
		for ( i = 0; i < n; i++ )
			if ( W[i] == P.Weapon )
				Sel = i;

	DT = FClamp(Now - WheelLastTime, 0.0, 0.05);
	if ( WheelLastTime <= 0 )
		DT = 0.016;
	WheelLastTime = Now;
	for ( i = 0; i < n; i++ )
	{
		if ( WheelItemName[i] != W[i].Name )
		{
			WheelItemName[i] = W[i].Name;
			WheelHot[i] = 0;
		}
		Target = float(i == Sel);
		WheelHot[i] += (Target - WheelHot[i]) * FMin(1.0, DT * 20.0);
	}

	C.Style = 5;
	CX = C.ClipX / 2;
	CY = C.ClipY / 2;
	RO = FMin(X(190 + Max(0, n - 8) * 3), C.ClipY * 0.39);
	RS = RO * 0.71;
	R0 = RO * 0.36;
	// Draw the selected sector last so its raised edge remains above neighbours.
	for ( Pass = 0; Pass < 2; Pass++ )
		for ( i = 0; i < n; i++ )
		{
			if ( (Pass == 0 && i == Sel) || (Pass == 1 && i != Sel) )
				continue;
			Ang = (float(i) / n - 0.25) * 2 * 3.14159265;
			Hot = WheelHot[i];
			Push = X(10) * Hot;
			SX = CX + Cos(Ang) * Push;
			SY = CY + Sin(Ang) * Push;
			Radius = RO * (1.0 + Hot * 0.025);
			if ( Hot > 0.01 )
			{
				Col = GroupColor(W[i].InventoryGroup);
				Col.A = byte(35 * Hot * A);
				WheelPart(C, WheelEdge[i], SX, SY, Radius * 1.018, Col);
			}
			WheelPart(C, WheelFill[i], SX, SY, Radius,
				MakeColor(byte(24 + Hot * 28), byte(25 + Hot * 29), byte(29 + Hot * 31), byte((190 + Hot * 30) * A)));
			Col = GroupColor(W[i].InventoryGroup);
			Col.A = byte((200 + Hot * 55) * A);
			WheelPart(C, WheelArc[i], SX, SY, Radius, Col);
			WheelPart(C, WheelEdge[i], SX, SY, Radius,
				MakeColor(245, 248, 255, byte((20 + Hot * 220) * A)));
			if ( i == Sel )
				WheelPart(C, WheelMark[i], SX, SY, Radius,
					MakeColor(245, 248, 255, byte(240 * A)));
			// Keep real game/server artwork horizontal and preserve its aspect.
			M = W[i].HudImage;
			if ( i == Sel && W[i].SelectedHudImage != None )
				M = W[i].SelectedHudImage;
			IW = FMin(X(84), FMin(RO * 0.47, 2 * 3.14159265 * RS / n * 0.82));
			IW *= 1.0 + Hot * 0.06;
			SX = CX + (RS + Push) * Cos(Ang);
			SY = CY + (RS + Push) * Sin(Ang);
			if ( M != None && M.MaterialUSize() > 0 && M.MaterialVSize() > 0 )
			{
				IH = IW * M.MaterialVSize() / M.MaterialUSize();
				if ( IH > RO * 0.34 )
				{
					IW *= RO * 0.34 / IH;
					IH = RO * 0.34;
				}
				C.SetDrawColor(255, 255, 255, byte((195 + Hot * 60) * A));
				C.SetPos(SX - IW / 2, SY - IH / 2);
				C.DrawTile(M, IW, IH, 0, 0, M.MaterialUSize(), M.MaterialVSize());
			}
			else
				Text(C, Left(W[i].ItemName, 6), SX, SY - X(8), H.LoadFont(8), 0.8,
					MakeColor(235, 240, 248, byte(255 * A)), 1);
		}
	WheelPart(C, WheelCentre, CX, CY, R0, MakeColor(255, 255, 255, byte(255 * A)));
	if ( Sel < 0 )
		return;
	Nm = class'MHMainLook'.static.NoColor(W[Sel].ItemName);
	SplitName(Nm, L1, L2);
	C.Font = H.LoadFont(6);
	L1 = class'MHSetSkin'.static.FitS(C, L1, R0 * 1.78);
	L2 = class'MHSetSkin'.static.FitS(C, L2, R0 * 1.78);
	Col = TextColor;
	Col.A = byte(255 * A);
	if ( L2 == "" )
		Text(C, L1, CX, CY - X(15), H.LoadFont(6), 1.0, Col, 1);
	else
	{
		Text(C, L1, CX, CY - X(27), H.LoadFont(6), 1.0, Col, 1);
		Text(C, L2, CX, CY - X(7), H.LoadFont(6), 1.0, Col, 1);
	}
	if ( W[Sel].GetAmmoClass(0) != None )
	{
		Col = MutedColor;
		Col.A = byte(255 * A);
		Text(C, W[Sel].MagAmmoRemaining $ " / " $ (W[Sel].AmmoAmount(0) - W[Sel].MagAmmoRemaining),
			CX, CY + X(20), H.LoadFont(7), 0.9, Col, 1);
	}
}

// цвет группы: 1 — холодное, 2 — пистолеты, 3 — основное, 4 — тяжёлое, 5 — снаряжение
function color GroupColor(int G)
{
	switch ( G )
	{
		case 1: return WarnColor;
		case 2: return CashColor;
		case 3: return AccentColor;
		case 4: return MakeColor(170, 120, 240, 255);
	}
	return HPColor;
}

// длинное имя — на две строки по ближайшему к середине пробелу
function SplitName(string Nm, out string L1, out string L2)
{
	local int i, Best, Mid0;

	L1 = Nm;
	L2 = "";
	if ( Len(Nm) <= 12 )
		return;
	Best = -1;
	Mid0 = Len(Nm) / 2;
	for ( i = 1; i < Len(Nm) - 1; i++ )
		if ( Mid(Nm, i, 1) == " " && ( Best < 0 || Abs(i - Mid0) < Abs(Best - Mid0) ) )
			Best = i;
	if ( Best < 0 )
		return;
	L1 = Left(Nm, Best);
	L2 = Mid(Nm, Best + 1);
}

function color MakeColor(byte R, byte G, byte B, byte A)
{
	local color Col;

	Col.R = R; Col.G = G; Col.B = B; Col.A = A;
	return Col;
}

defaultproperties
{
	AbilityAltText="спецатака"
	AbilitySprintText="рывок"
	AbilityFatalityText="фаталити"
	PawnPyramidText="Пирамидоголовый"
	PawnTyrantText="Тиран"
	bVisible=true
	bActive=true
	bRequiresTick=true
	bEnabled=true
	bDebug=false
	bHideServerHUD=true
	bHideByFlag=true
	PanelAlpha=175

	ArrowColor=(R=100,G=205,B=232,A=255)
	AccentColor=(R=72,G=189,B=228,A=255)
	TextColor=(R=232,G=241,B=245,A=255)
	MutedColor=(R=143,G=163,B=173,A=255)
	HPColor=(R=79,G=209,B=107,A=255)
	ArmorColor=(R=61,G=143,B=240,A=255)
	CashColor=(R=230,G=194,B=90,A=255)
	WarnColor=(R=255,G=90,B=79,A=255)
	OverColor=(R=186,G=120,B=255,A=255)
	PanelColor=(R=26,G=36,B=46,A=175)
	PanelBase=(R=20,G=22,B=26,A=175)
	XPNumColor=(R=255,G=184,B=64,A=255)
	EdgeColor=(R=170,G=220,B=240,A=70)

	ShopText="МАГАЗИН"
	WaveText="ВОЛНА"
	ZedsText="ЗЕДОВ"
	UntilWaveText="ДО ВОЛНЫ"
	TalkingText="ГОВОРИТ"
	TeleportText="телепорт"
	SpecialText="спецудар"
	TraderText="ТОРГОВЕЦ"
	StimText="ВЫ УКОЛОЛИ"
	ToastLevelText="уровень"
	ToastPrestigeText="престиж"
	ToastYouText="Новый уровень"
	VoteLeftText="Голосование за карту: осталось"
	SecText="с"
	VoiceMoreText="Дальше"
	YouText="ВЫ"
	StimWeakText="ослабл."
	StimCDText="откат"
	LevelText="ур."
	XPText="XP x"
	KilledText="убил"
	FeedMax=5
	FeedTime=6.0
	bWheel=true
	ToastMessages(0)="KFCriticalEventPlus"
	ToastMessages(1)="CriticalEventPlus"
	ToastMessages(2)="KFVetEarnedMessagePL"
	ToastMessages(3)="KFVetEarnedMessageSR"
	ToastMessages(4)="SRGotPrestigeMessageScreen"
	ToastMessages(7)="SRGotPrestigeMessageConsole"
	ToastMessages(5)="SRMessageWeaponRestricts"
	ToastMessages(6)="SRMessagePlayerWarning"
	ToastMessages(8)="xVictimMessage"
	ToastMessages(9)="KFInvasionMessage"
	ToastMessages(10)="WaitingMessage"
	ToastMessages(11)="KFVoteTimeMessage"
	SilentMessages(0)="RG6LLISwitchMessage"
	StatNames(0)="УРОН"
	StatNames(1)="ЛЕЧЕНИЕ"
	StatNames(2)="СВАРКА"
	StatNames(3)="ОПЫТ"
	StatColors(0)=(R=255,G=214,B=90,A=255)
	StatColors(1)=(R=79,G=209,B=107,A=255)
	StatColors(2)=(R=61,G=143,B=240,A=255)
	StatColors(3)=(R=190,G=150,B=255,A=255)
	SpottedText="ЗАМЕТНОСТЬ"
	StaminaText="ВЫНОСЛИВОСТЬ"
	XPTotalText="Опыт, всего"
	XPBaseText="база"
	XPPrestigeText="престиж"
	XPWeaponText="оружие"
	XPWaveText="волна"

	PerkTex(0)="Berserker=Berserker"
	PerkTex(1)="Commando=Commando"
	PerkTex(2)="Demolitions=Demolition"
	PerkTex(3)="FieldMedic=Medic"
	PerkTex(4)="Firebug=Chemist"
	PerkTex(5)="GunFighter=Gunfighter"
	PerkTex(6)="Juggernaut=Juggernaut"
	PerkTex(7)="Phantom=Infiltrator"
	PerkTex(8)="Saboteur=Saboteur"
	PerkTex(9)="Sharpshooter=SharpShooter"
	PerkTex(10)="SupportSpec=Support"
	PerkTex(11)="Technician=Engineer"
	PerkColors(0)="Green"
	PerkColors(1)="Orange"
	PerkColors(2)="Blue"
	PerkColors(3)="Purple"
	PerkColors(4)="Red"
	PerkColors(5)="Silver"
	PerkColors(6)="Dark"
	PerkColors(7)="Gold"
	PerkColors(8)="Master"
	PerkColors(9)="Elite"

	PerkNames(0)="Berserker=Берсерк"
	PerkNames(1)="Commando=Коммандос"
	PerkNames(2)="Demolitions=Подрывник"
	PerkNames(3)="FieldMedic=Медик"
	PerkNames(4)="Firebug=Поджигатель"
	PerkNames(5)="GunFighter=Стрелок"
	PerkNames(6)="Juggernaut=Джаггернаут"
	PerkNames(7)="Phantom=Инфильтратор"
	PerkNames(8)="Saboteur=Диверсант"
	PerkNames(9)="Sharpshooter=Снайпер"
	PerkNames(10)="SupportSpec=Поддержка"
	PerkNames(11)="Technician=Техник"

}




