// Правки лобби (KFGUI.LobbyMenu и наследник Sunrise Masters.SRLobbyMenu) кодом, без патча пакетов сервера:
// - кружок волны справа сверху (WaveBG: старая текстура Hud_Bio_Circle, номер почти не виден) -> тёмный диск
//   с кольцом прогресса волн цветом акцента, номер белым;
// - тёмные подписи (строка игрока «Lv N Pr M Перк» у Sunrise — (19,19,19)) -> светлые, каждый кадр:
//   строки игроков создаются заново, когда люди заходят.
// - список игроков -> карточки по 3 в ряд, как в демке (#lobby): строки Sunrise (SRLobbyMenu.AddPlayer — фон
//   KFPlayerReadyBar, галочка с ником, иконка перка, подпись «Lv N Pr M Перк», шаг 0.045) прячем и по их данным
//   рисуем карточки: иконка перка в цвете ступени, ник, уровень и перк, «ГОТОВ / НЕ ГОТОВ».
//   Автор 02.11: «логика как у Sunrise, только современный вид карточками» — без золотой рамки и «ВЫ», крупнее,
//   на всю левую часть (0.01..0.48), не по высоте строк Sunrise; сообщение сервера (ADBackground) — под карточками;
// - секции и кнопки подвала (Готов, Меню, Настройки, Отключиться, SUNRISE PROJECT) — оформлением MHSettingsLook.
// Объект — невидимый компонент страницы; его OnDraw вызывается каждый кадр. Подключает MHKeeper (Apply).
class MHLobbyLook extends GUIComponent;

var LobbyMenu Page;
struct LobbyRow
{
	var string Name, Vet;
	var bool bReady;
	var Material Perk;
	var Color PerkCol;
	var byte State;     // 0 — не готов, 1 — готов, 2 — уже в игре
	var Material Portrait;   // портрет персонажа (запись xUtil по PRI.CharacterName), как в демке
};
var array<string> PortName;     // кэш портретов: имя персонажа -> материал (FindPlayerRecord не на каждый кадр)
var array<Material> PortMat;
var array<string> PerkArtKey;      // per-class and rank cache: avoid loading textures every frame
var array<Material> PerkArtMat;
var array<LobbyRow> Rows;    // строки Sunrise (иконка перка в цвете ступени, «Lv N Pr M Перк»)
var array<LobbyRow> Cards;   // все игроки сервера (PRIArray) + данные строк Sunrise по нику
var string ReadyText, NotReadyText, InGameText, GameOnText, WaveText;
var MHSettingsLook Look;        // помощник: кнопки и секции тем же видом, что в «Параметрах»
var array<GUIComponent> Done;   // уже оформленные кнопки/секции

static function Apply(LobbyMenu M)
{
	local int i;
	local MHLobbyLook L;

	if ( M == None )
		return;
	for ( i = 0; i < M.Controls.Length; i++ )
		if ( MHLobbyLook(M.Controls[i]) != None )
			return;
	L = MHLobbyLook(M.AddComponent("ModernHUD.MHLobbyLook"));
	if ( L != None )
	{
		L.Page = M;
		L.OnDraw = L.Fix;
		L.Look = MHSettingsLook(M.AddComponent("ModernHUD.MHSettingsLook"));
		if ( L.Look != None )
			L.Look.BtnGap = 0.006;
		// «Текущий навык»: Sunrise рисует строку перка от i_BGPerk (+5, +30 px) — под нашей подписью секции она стояла
		// выше и правее, чем нужно (автор: «чуть ниже и левее»). Сдвигаем i_BGPerk, рамку секции рисуем на старом месте.
		if ( M.i_BGPerk != None && L.Look != None )
		{
			M.i_BGPerk.WinLeft -= 0.004;
			M.i_BGPerk.WinTop += 0.009;
			M.i_BGPerk.WinHeight -= 0.009;
			L.Look.ShiftComp = M.i_BGPerk;
			L.Look.ShiftX = 0.004;
			L.Look.ShiftY = 0.009;
		}
		if ( M.label_TimeOutCounter != None )
			M.label_TimeOutCounter.OnDraw = L.TimerDraw;
		if ( M.WaveBG != None )
			M.WaveBG.OnDraw = L.DrawWave;
		if ( M.WaveLabel != None )
		{
			M.WaveLabel.TextColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(255, 255, 255, 255));
			M.WaveLabel.TextFont = "UT2MenuFont";
		}
		// Sunrise draws the current-perk row in LobbyMenu.DrawPerk (OnRendered),
		// not in a GUIImage. Preserve its draw and overlay only the icon afterwards.
		if ( M.IsA('SRLobbyMenu') )
			M.OnRendered = L.RenderLobby;
		Log("ModernHUD: lobby restyled");
	}
}

// Keep Sunrise's portrait, effects, name, progress and interaction intact.
// If there is no matching new icon, leave its original rendering untouched.
function RenderLobby(Canvas C)
{
	local KFPlayerReplicationInfo PRI;
	local Material M;
	local float X, Y, H, S, Pad;

	if ( Page == None )
		return;
	Page.DrawPerk(C);
	if ( Page.i_BGPerk == None || PlayerOwner() == None )
		return;
	PRI = KFPlayerReplicationInfo(PlayerOwner().PlayerReplicationInfo);
	M = PlayerPerkArt(PRI);
	if ( M == None || Page.PerkBackground == None )
		return;
	X = Page.i_BGPerk.ActualLeft() + 5;
	Y = Page.i_BGPerk.ActualTop() + 30 + Page.ItemSpacing / 2;
	H = Page.i_BGPerk.ActualHeight() - 37;
	S = H - Page.ItemSpacing;
	Pad = Page.IconBorder * H;
	if ( S <= 2 * Pad || S > Page.i_BGPerk.ActualWidth() )
		return;
	C.Style = 1;
	C.SetDrawColor(255, 255, 255, 255);
	C.SetPos(X, Y);
	C.DrawTileStretched(Page.PerkBackground, S, S);
	C.Style = 5;
	C.SetPos(X + Pad, Y + Pad);
	C.DrawTile(M, S - 2 * Pad, S - 2 * Pad, 0, 0, M.MaterialUSize(), M.MaterialVSize());
}

function bool Fix(Canvas C)
{
	local int i;
	local GUILabel L;

	for ( i = 0; i < Page.Controls.Length; i++ )
	{
		L = GUILabel(Page.Controls[i]);
		if ( L != None && L != Page.WaveLabel && L.TextColor.R < 60 && L.TextColor.G < 60 && L.TextColor.B < 60 )
			L.TextColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(210, 210, 214, 255));
	}
	CollectRows();
	CollectCards();
	DrawCards(C);
	StyleTree(Page);
	return true;
}

// Кнопки подвала и секции лобби — видом «Параметров» (тёмные с рамкой, иконка, «Готов» залит акцентом).
function StyleTree(GUIComponent Co)
{
	local int i;
	local GUIMultiComponent MC;
	local LobbyFooter Ft;

	if ( Co == None || Look == None || Co == Look || Co == self )
		return;
	for ( i = 0; i < Done.Length; i++ )
		if ( Done[i] == Co )
			return;
	if ( LobbyFooter(Co) != None )
	{
		Ft = LobbyFooter(Co);
		Mark(Ft);
		Btn(Ft.b_Ready, Texture'MMIcoPlay', true);
		Btn(Ft.b_Perks, Texture'MMIcoHex');
		Btn(Ft.b_Options, Texture'MMIcoSettings');
		Btn(Ft.b_Cancel, Texture'BRIcoBack', false, 2);
		for ( i = 0; i < Ft.Controls.Length; i++ )
			if ( GUIButton(Ft.Controls[i]) != None )
				Btn(GUIButton(Ft.Controls[i]), Texture'MMIcoNet', false, 1);   // SUNRISE PROJECT (форум) — золотая
		return;
	}
	if ( GUISectionBackground(Co) != None )
	{
		Mark(Co);
		Look.AddSkin(Co, 1);
	}
	// эффекты перка: печатная машинка с тонким курсором вместо квадрата (MHSettingsLook.DrawTeletype)
	else if ( GUIScrollText(Co) != None )
	{
		Mark(Co);
		Look.AddSkin(Co, 14);
	}
	MC = GUIMultiComponent(Co);
	if ( MC != None )
		for ( i = 0; i < MC.Controls.Length; i++ )
			StyleTree(MC.Controls[i]);
}

function Mark(GUIComponent Co)
{
	Done[Done.Length] = Co;
}

function Btn(GUIButton B, Material Ico, optional bool bPri, optional int Tone)
{
	local int i;

	if ( B == None )
		return;
	for ( i = 0; i < Done.Length; i++ )
		if ( Done[i] == B )
			return;
	Mark(B);
	Look.AddButton(B, Ico, bPri, Tone);
}

function bool Skip(Canvas C)
{
	return true;
}

// «Начало игры через - : 15» Sunrise пишет и тогда, когда игра уже идёт (зашли посреди матча) — пишем «Игра идёт».
function bool TimerDraw(Canvas C)
{
	local KFGameReplicationInfo G;

	G = KFGameReplicationInfo(PlayerOwner().GameReplicationInfo);
	if ( G != None && G.bMatchHasBegun )
		Page.label_TimeOutCounter.Caption = GameOnText @ WaveText @ (G.WaveNumber + 1) $ "/" $ G.FinalWave;
	return false;
}

// Портрет персонажа: как у лобби KF (SetPlayerRec — запись персонажа по имени, поле Portrait), с кэшем.
function Material Portrait(string Ch)
{
	local int i;
	local Material M;

	if ( Ch == "" )
		return None;
	for ( i = 0; i < PortName.Length; i++ )
		if ( PortName[i] ~= Ch )
			return PortMat[i];
	M = class'xUtil'.static.FindPlayerRecord(Ch).Portrait;
	PortName[PortName.Length] = Ch;
	PortMat[PortMat.Length] = M;
	return M;
}

// Все игроки сервера: Sunrise показывает в строках не всех (MaxPlayersOnList) и «не готов» у тех, кто уже играет.
// All card data comes from the same PRI. Nicknames are not player identities:
// Sunrise truncates them to 20 characters and different players may share a prefix.
function CollectCards()
{
	local KFGameReplicationInfo G;
	local KFPlayerReplicationInfo P;
	local int i, k;
	local string Prestige;
	local Material NewPerk;

	Cards.Length = 0;
	if ( PlayerOwner() == None )
		return;
	G = KFGameReplicationInfo(PlayerOwner().GameReplicationInfo);
	if ( G == None )
	{
		Cards = Rows;
		return;
	}
	for ( i = 0; i < G.PRIArray.Length; i++ )
	{
		P = KFPlayerReplicationInfo(G.PRIArray[i]);
		if ( P == None || P.bOnlySpectator )
			continue;
		k = Cards.Length;
		Cards.Length = k + 1;
		Cards[k].Name = P.PlayerName;
		Cards[k].Portrait = Portrait(P.CharacterName);
		if ( P.bReadyToPlay )
			Cards[k].State = 1;
		else if ( G.bMatchHasBegun && !P.bWaitingPlayer )
			Cards[k].State = 2;
		Cards[k].bReady = Cards[k].State != 0;
		if ( P.ClientVeteranSkill != None )
		{
			Cards[k].Perk = P.ClientVeteranSkill.default.OnHUDIcon;
			Cards[k].PerkCol = class'Canvas'.static.MakeColor(255, 255, 255, 255);
			Prestige = P.GetPropertyText("PrestigeLevel");
			if ( Prestige != "" && int(Prestige) >= 250 )
				Cards[k].Vet = "Pr" @ Prestige;
			else
			{
				Cards[k].Vet = "Lv" @ P.ClientVeteranSkillLevel;
				if ( Prestige != "" )
					Cards[k].Vet = Cards[k].Vet @ "Pr" @ Prestige;
			}
			Cards[k].Vet = Cards[k].Vet @ P.ClientVeteranSkill.default.VeterancyName;
		}
		// Prefer our art for Sunrise when the replicated class, level and prestige are available.
		// Never apply Sunrise's image tint to our already-coloured texture.
		NewPerk = PlayerPerkArt(P);
		if ( NewPerk != None )
		{
			Cards[k].Perk = NewPerk;
			Cards[k].PerkCol = class'Canvas'.static.MakeColor(255, 255, 255, 255);
		}
	}
}

// Same class mapping and level/prestige boundaries as MHOverlay.DrawPerk.
// Missing prestige/class/art is left to the original Sunrise/vanilla fallback.
function Material PlayerPerkArt(KFPlayerReplicationInfo P)
{
	local string Cls, Base, Prestige, Key, Tier;
	local int i, k, L, Idx;
	local Material M;

	if ( P == None || P.ClientVeteranSkill == None )
		return None;
	Prestige = P.GetPropertyText("PrestigeLevel");
	if ( Prestige == "" )
		return None;
	Cls = string(P.ClientVeteranSkill.Name);
	L = P.ClientVeteranSkillLevel;
	Key = Cls $ ":" $ L $ ":" $ Prestige;
	for ( i = 0; i < PerkArtKey.Length; i++ )
		if ( PerkArtKey[i] == Key )
			return PerkArtMat[i];
	for ( i = 0; i < class'MHOverlay'.default.PerkTex.Length; i++ )
	{
		k = InStr(class'MHOverlay'.default.PerkTex[i], "=");
		if ( k > 0 && InStr(Cls, Left(class'MHOverlay'.default.PerkTex[i], k)) >= 0 )
		{
			Base = Mid(class'MHOverlay'.default.PerkTex[i], k + 1);
			break;
		}
	}
	if ( Base != "" )
	{
		if ( int(Prestige) >= 250 )
			Idx = 9;
		else if ( L >= 40 )
			Idx = 8;
		else if ( L < 6 )
			Idx = 0;
		else
			Idx = (L - 1) / 5;
		if ( Idx >= 0 && Idx < class'MHOverlay'.default.PerkColors.Length )
		{
			Tier = class'MHOverlay'.default.PerkColors[Idx];
			M = class'MHPerkArt'.static.Find(Base, Tier);
		}
	}
	PerkArtKey[PerkArtKey.Length] = Key;
	PerkArtMat[PerkArtMat.Length] = M;
	return M;
}

// Номер строки Sunrise по WinTop (Top = номер * 0.045, у каждой части своё смещение).
function int RowOf(GUIComponent Co, float Base)
{
	return int((Co.WinTop - Base) / 0.045 + 0.5);
}

function RowAt(int k)
{
	if ( k >= Rows.Length )
		Rows.Length = k + 1;
}

// Строки игроков Sunrise: находим по месту (WinLeft) и прячем, данные — в Rows. Строки Sunrise пересоздаёт,
// поэтому каждый кадр. В ванильном лобби KF (не Sunrise) строк такого вида нет — карточек не будет.
function CollectRows()
{
	local int i, k;
	local GUIComponent Co;
	local moCheckBox RB;

	Rows.Length = 0;
	for ( i = 0; i < Page.Controls.Length; i++ )
	{
		Co = Page.Controls[i];
		if ( Co == None || Co.WinTop < 0.03 )
			continue;
		if ( KFPlayerReadyBar(Co) != None && Abs(Co.WinLeft - 0.04) < 0.005 )
			Co.OnDraw = Skip;
		else if ( moCheckBox(Co) != None && Abs(Co.WinLeft - 0.075) < 0.005 )
		{
			RB = moCheckBox(Co);
			k = RowOf(Co, 0.0475);
			if ( k < 0 || k > 40 )
				continue;
			RowAt(k);
			Rows[k].Name = RB.Caption;
			if ( Left(Rows[k].Name, 1) == " " )
				Rows[k].Name = Mid(Rows[k].Name, 1);
			Rows[k].bReady = RB.IsChecked();
			Co.OnDraw = Skip;
		}
		else if ( GUIImage(Co) != None && Abs(Co.WinLeft - 0.0418) < 0.003 && Abs(Co.WinWidth - 0.039) < 0.003 )
		{
			k = RowOf(Co, 0.043);
			if ( k < 0 || k > 40 )
				continue;
			RowAt(k);
			Rows[k].Perk = GUIImage(Co).Image;
			Rows[k].PerkCol = GUIImage(Co).ImageColor;
			Co.OnDraw = Skip;
		}
		else if ( GUILabel(Co) != None && Abs(Co.WinLeft - 0.22907) < 0.003 )
		{
			k = RowOf(Co, 0.04);
			if ( k < 0 || k > 40 )
				continue;
			RowAt(k);
			Rows[k].Vet = GUILabel(Co).Caption;
			Co.OnDraw = Skip;
		}
	}
}

// Карточки как в демке (#lobby): на всю левую часть до панели карты (0.01..0.48 ширины), 2 в ряд (больше 6 игроков —
// 3 в ряд), высота — сколько влезает до чата, но не больше 0.10 и не меньше 0.05 экрана. Сообщение сервера
// (ADBackground, Sunrise ставит его под строками) переносим под карточки; если места мало — прячем.
function DrawCards(Canvas C)
{
	local int i, n, Cols, Col, Row, NRows;
	local float X0, Y0, AW, AH, Gap, CW, CH, X, Y, S, XL, YL, TX, Bottom, ChatTop, PW, LX;
	local Color Acc, Ok;
	local string St;

	n = 0;
	for ( i = 0; i < Cards.Length; i++ )
		if ( Cards[i].Name != "" )
			n++;
	if ( n == 0 )
		return;
	X0 = int(0.01 * C.ClipX);
	Y0 = int(0.045 * C.ClipY);
	AW = 0.47 * C.ClipX;
	ChatTop = 0.6 * C.ClipY;
	if ( Page.t_ChatBox != None && Page.t_ChatBox.ActualTop() > Y0 + 60 )
		ChatTop = Page.t_ChatBox.ActualTop();
	AH = ChatTop - Y0 - 0.01 * C.ClipY;
	Gap = int(0.006 * C.ClipX);
	Cols = 2;
	if ( n > 6 )
		Cols = 3;
	CW = int((AW - (Cols - 1) * Gap) / Cols);
	NRows = (n + Cols - 1) / Cols;
	CH = int(FClamp((AH * 0.7 - (NRows - 1) * Gap) / NRows, 0.05 * C.ClipY, 0.10 * C.ClipY));
	Acc = class'MHMainLook'.static.AccentColor();
	Ok = class'Canvas'.static.MakeColor(96, 200, 110, 255);
	C.Style = 5;
	n = 0;
	for ( i = 0; i < Cards.Length; i++ )
	{
		if ( Cards[i].Name == "" )
			continue;
		Col = n % Cols;
		Row = n / Cols;
		n++;
		X = X0 + Col * (CW + Gap);
		Y = Y0 + Row * (CH + Gap);
		Box(C, X, Y, CW, CH, class'Canvas'.static.MakeColor(16, 16, 19, 232));
		Frame(C, X, Y, CW, CH, class'Canvas'.static.MakeColor(255, 255, 255, 24));
		// слева полоса готовности (готов — зелёная, нет — акцент приглушённо)
		if ( Cards[i].State == 1 )
			Box(C, X, Y, 3, CH, Ok);
		else if ( Cards[i].State == 2 )
			Box(C, X, Y, 3, CH, class'Canvas'.static.MakeColor(200, 202, 208, 160));
		else
			Box(C, X, Y, 3, CH, class'Canvas'.static.MakeColor(Acc.R, Acc.G, Acc.B, 90));
		// портрет персонажа слева на всю высоту (верх картинки — лицо), как в демке; нет портрета — крупный значок перка
		PW = 0;
		if ( Cards[i].Portrait != None && Cards[i].Portrait.MaterialUSize() > 0 )
		{
			PW = int(CH * 0.72);
			C.DrawColor = class'Canvas'.static.MakeColor(255, 255, 255, 255);
			C.SetPos(X + 3, Y + 1);
			C.DrawTile(Cards[i].Portrait, PW, CH - 2, 0, Cards[i].Portrait.MaterialVSize() * 0.03,
				Cards[i].Portrait.MaterialUSize(), Cards[i].Portrait.MaterialUSize() * (CH - 2) / PW);
			Box(C, X + 3 + PW - 1, Y, 1, CH, class'Canvas'.static.MakeColor(255, 255, 255, 24));
			TX = X + 3 + PW + CH * 0.14;
		}
		else
		{
			S = int(CH * 0.66);
			if ( Cards[i].Perk != None )
			{
				C.DrawColor = Cards[i].PerkCol;
				if ( C.DrawColor.A == 0 )
					C.DrawColor.A = 255;
				C.SetPos(X + CH * 0.17, Y + (CH - S) / 2);
				C.DrawTile(Cards[i].Perk, S, S, 0, 0, Cards[i].Perk.MaterialUSize(), Cards[i].Perk.MaterialVSize());
			}
			TX = X + CH * 0.17 + S + CH * 0.18;
		}
		// ник крупно
		C.Font = Controller.GetMenuFont("UT2MenuFont").GetFont(C.ClipX);
		C.StrLen("Ag", XL, YL);
		if ( YL > CH * 0.42 )
			C.Font = Controller.GetMenuFont("UT2SmallFont").GetFont(C.ClipX);
		C.StrLen("Ag", XL, YL);
		C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(238, 239, 242, 255));
		C.SetPos(TX, Y + CH * 0.12);
		C.DrawTextClipped(Fit(C, Cards[i].Name, X + CW - TX - CH * 0.15));
		Bottom = Y + CH * 0.12 + YL;
		// «Lv N Pr M Перк» — приглушённо; при портрете слева от неё значок перка (в цвете ступени)
		C.Font = Controller.GetMenuFont("UT2SmallFont").GetFont(C.ClipX * 0.85);
		C.StrLen("Ag", XL, YL);
		LX = TX;
		if ( PW > 0 && Cards[i].Perk != None )
		{
			// Use the available lower part of the card instead of a text-sized icon.
			S = int(FMin(CH * 0.50, FMax(YL * 1.8, CH * 0.44)));
			C.DrawColor = Cards[i].PerkCol;
			if ( C.DrawColor.A == 0 )
				C.DrawColor.A = 255;
			C.SetPos(TX, Y + CH - S - CH * 0.08);
			C.DrawTile(Cards[i].Perk, S, S, 0, 0, Cards[i].Perk.MaterialUSize(), Cards[i].Perk.MaterialVSize());
			LX = TX + S + CH * 0.06;
		}
		C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(150, 152, 158, 255));
		C.SetPos(LX, Bottom + CH * 0.03);
		C.DrawTextClipped(Fit(C, Cards[i].Vet, X + CW - LX - CH * 0.15));
		// готовность — справа снизу
		if ( Cards[i].State == 1 )
		{
			St = ReadyText;
			C.DrawColor = Ok;
		}
		else if ( Cards[i].State == 2 )
		{
			St = InGameText;
			C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(200, 202, 208, 255));
		}
		else
		{
			St = NotReadyText;
			C.DrawColor = class'MHMainLook'.static.Tint(class'Canvas'.static.MakeColor(120, 122, 128, 255));
		}
		C.StrLen(St, XL, YL);
		C.SetPos(X + CW - XL - CH * 0.15, Y + CH - YL - CH * 0.1);
		C.DrawTextClipped(St);
	}
	MoveMOTD(C, Y0 + NRows * (CH + Gap), ChatTop);
}

// Сообщение сервера Sunrise — под карточками до чата. Sunrise двигает его только вниз (Top >= ADBackground.WinTop),
// поэтому после нашего переноса он его не трогает.
function MoveMOTD(Canvas C, float Top, float ChatTop)
{
	local GUIComponent AD;

	AD = Page.ADBackground;
	if ( AD == None )
		return;
	AD.WinTop = Top / C.ClipY + 0.005;
	AD.WinLeft = 0.01;
	AD.WinWidth = 0.47;
	AD.WinHeight = (ChatTop - Top) / C.ClipY - 0.015;
	if ( AD.WinHeight < 0.08 && AD.bVisible )
		AD.SetVisibility(false);
	else if ( AD.WinHeight >= 0.08 && !AD.bVisible )
		AD.SetVisibility(true);
}

function Box(Canvas C, float X, float Y, float W, float H, Color Col)
{
	C.DrawColor = Col;
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHWhite', W, H, 0, 0, 8, 8);
}

function Frame(Canvas C, float X, float Y, float W, float H, Color Col)
{
	Box(C, X, Y, W, 1, Col);
	Box(C, X, Y + H - 1, W, 1, Col);
	Box(C, X, Y, 1, H, Col);
	Box(C, X + W - 1, Y, 1, H, Col);
}

function string Fit(Canvas C, string S, float W)
{
	local float XL, YL;

	C.StrLen(S, XL, YL);
	while ( XL > W && Len(S) > 1 )
	{
		S = Left(S, Len(S) - 1);
		C.StrLen(S $ "..", XL, YL);
		if ( XL <= W )
			return S $ "..";
	}
	return S;
}

// Тёмный диск, тусклое полное кольцо и кольцо прогресса волн (номер волны / последняя) цветом акцента.
function bool DrawWave(Canvas C)
{
	local float X, Y, S, Frac;
	local KFGameReplicationInfo G;
	local Color Acc;
	local int K;

	// центр — по подписи «6/7»: Sunrise каждый кадр делает её квадратной у левого края (WinWidth = высота),
	// а картинка фона шире — по её центру номер выходил левее кольца (тест 02.11)
	S = FMin(Page.WaveBG.ActualWidth(), Page.WaveBG.ActualHeight());
	if ( Page.WaveLabel != None )
	{
		X = Page.WaveLabel.ActualLeft() + Page.WaveLabel.ActualWidth() / 2 - S / 2;
		Y = Page.WaveLabel.ActualTop() + Page.WaveLabel.ActualHeight() / 2 - S / 2;
	}
	else
	{
		X = Page.WaveBG.ActualLeft() + (Page.WaveBG.ActualWidth() - S) / 2;
		Y = Page.WaveBG.ActualTop() + (Page.WaveBG.ActualHeight() - S) / 2;
	}
	G = KFGameReplicationInfo(PlayerOwner().GameReplicationInfo);
	Frac = 0;
	if ( G != None && G.FinalWave > 0 )
		Frac = FClamp(float(G.WaveNumber + 1) / float(G.FinalWave), 0, 1);
	Acc = class'MHMainLook'.static.AccentColor();

	C.Style = 5; // STY_Alpha
	C.DrawColor = class'Canvas'.static.MakeColor(10, 10, 12, 225);
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHDisc', S, S, 0, 0, 128, 128);
	C.DrawColor = class'Canvas'.static.MakeColor(255, 255, 255, 30);
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHRing', S, S, 7 * 128, 7 * 128, 128, 128);
	K = Clamp(int(Frac * 63 + 0.5), 0, 63);
	C.DrawColor = Acc;
	C.SetPos(X, Y);
	C.DrawTile(Texture'MHRing', S, S, (K % 8) * 128, (K / 8) * 128, 128, 128);
	return true;
}

defaultproperties
{
	WinLeft=0
	WinTop=0
	WinWidth=0.001
	WinHeight=0.001
	bAcceptsInput=false
	bNeverFocus=true
	bTabStop=false
	RenderWeight=0.01
	ReadyText="ГОТОВ"
	InGameText="В ИГРЕ"
	GameOnText="Игра идет:"
	WaveText="волна"
	NotReadyText="НЕ ГОТОВ"
}
