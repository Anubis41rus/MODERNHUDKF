// Магазин (KFGUI.GUIBuyMenu и наследник Sunrise Masters.SRGUIBuyMenu). Списки инвентаря и товаров Sunrise рисует
// чёрным текстом (SetDrawColor(0,0,0), белым — только под мышью): так было задумано под светлые ванильные плашки,
// на наших тёмных текст пропадал (автор 02.11: «буквы чёрные»). Отрисовку строк оставляем серверу (плашки, иконки
// перков — у Sunrise свои), а поверх тем же шрифтом в тех же координатах пишем светлый текст — чёрный остаётся тенью.
// Координаты — как в DrawInvItem у KFBuyMenuInvList/KFBuyMenuSaleList (Sunrise их не меняет, сверено по байткоду).
// Подключает MHKeeper (Apply при открытии магазина и раз в секунду — списки создаются при открытии вкладки).
class MHShopLook extends MHSettingsLook;

var GUIBuyMenu Shop;
var string GroupText;        // SRBuyMenuSaleList.WeaponGroupText («Группа оружия») — поле Sunrise, читаем текстом

static function ApplyShop(GUIBuyMenu M)
{
	local int i;
	local MHShopLook L;

	if ( M == None )
		return;
	for ( i = 0; i < M.Controls.Length; i++ )
		if ( MHShopLook(M.Controls[i]) != None )
		{
			MHShopLook(M.Controls[i]).ShopScan(M);
			return;
		}
	L = MHShopLook(M.AddComponent("ModernHUD.MHShopLook"));
	if ( L != None )
	{
		L.Shop = M;
		L.ShopScan(M);
		Log("ModernHUD: shop restyled, lists " $ L.Skinned.Length);
	}
}

function ShopScan(GUIComponent C)
{
	local int i;
	local GUIMultiComponent MC;

	if ( C == None || C == self )
		return;
	if ( KFBuyMenuInvList(C) != None )
		Hook(C, 8);
	else if ( KFBuyMenuSaleList(C) != None )
		Hook(C, 9);
	MC = GUIMultiComponent(C);
	if ( MC != None )
		for ( i = 0; i < MC.Controls.Length; i++ )
			ShopScan(MC.Controls[i]);
}

function Hook(GUIComponent Li, int Kind)
{
	local int i;
	local MHSkin S;

	for ( i = 0; i < Skinned.Length; i++ )
		if ( Skinned[i] == Li )
			return;
	S = new class'MHSkin';
	S.T = Li;
	S.Kind = Kind;
	S.L = self;
	if ( Kind == 8 )
		GUIVertList(Li).OnDrawItem = S.DrawShop;
	else
	{
		GUIVertList(Li).OnDrawItem = S.DrawShop;
		GroupText = Li.GetPropertyText("WeaponGroupText");
	}
	Skins[Skins.Length] = S;
	Skinned[Skinned.Length] = Li;
}

// Цвет текста строки: под мышью — белый, недоступно — приглушённо, иначе светлый (с оттенком акцента).
function Color ShopText(bool bHot, bool bOff)
{
	if ( bHot )
		return RGBA(255, 255, 255, 255);
	if ( bOff )
		return class'MHMainLook'.static.Tint(RGBA(125, 127, 132, 255));
	return class'MHMainLook'.static.Tint(RGBA(225, 227, 231, 255));
}

function Put(Canvas C, string S, float X, float Y, Color Col)
{
	C.DrawColor = Col;
	C.SetPos(X, Y);
	C.DrawText(S);
}

// Инвентарь: имя, цены «+1 обойма» и «Полный» (ремонт брони) — поверх строки Sunrise.
function DrawInv(Canvas C, KFBuyMenuInvList Li, int i, float X, float Y, float W, float H, bool bSel, bool bPend)
{
	local float IconBG, ItemBGW, AmmoBGW, ClipW, FillW, TX, SW, SH, Score;
	local GUIBuyable B;
	local bool bOff;

	if ( Li == None || PlayerOwner() == None || PlayerOwner().PlayerReplicationInfo == None )
		return;
	if ( i < 0 || i >= Li.MyBuyables.Length || Li.MyBuyables[i] == None )
		return;
	Li.DrawInvItem(C, i, X, Y, W, H, bSel, bPend);
	B = Li.MyBuyables[i];
	Score = PlayerOwner().PlayerReplicationInfo.Score;
	IconBG = H;
	ItemBGW = W * Li.ItemBGWidthScale - IconBG;
	AmmoBGW = W * Li.AmmoBGWidthScale;
	if ( !B.bIsVest )
	{
		FillW = (1.0 - Li.ItemBGWidthScale - Li.AmmoBGWidthScale) * W - Li.ButtonSpacing;
		ClipW = FillW * Li.ClipButtonWidthScale;
		FillW -= ClipW;
	}
	else
		FillW = (1.0 - Li.ItemBGWidthScale - Li.AmmoBGWidthScale) * W;
	C.Style = 1;
	TX = X + IconBG;
	if ( i < Li.NameStrings.Length )
	{
		C.StrLen(Li.NameStrings[i], SW, SH);
		Put(C, Li.NameStrings[i], TX + Li.ItemNameSpacing, Y + (H - SH) / 2.0, ShopText(i == Li.MouseOverIndex && Li.MouseOverXIndex == 0, false));
	}
	if ( B.bMelee )
	{
		C.SetDrawColor(255, 255, 255, 255);
		return;
	}
	TX += ItemBGW + Li.AmmoSpacing + AmmoBGW + Li.AmmoSpacing;
	if ( !B.bIsVest )
	{
		bOff = B.ItemAmmoCurrent >= B.ItemAmmoMax || ( Score < B.ItemFillAmmoCost && Score < B.ItemAmmoCost );
		if ( i < Li.ClipPriceStrings.Length )
		{
			C.StrLen(Li.ClipPriceStrings[i], SW, SH);
			Put(C, Li.ClipPriceStrings[i], TX + (ClipW - SW) / 2.0, Y + (H - SH) / 2.0,
				ShopText(!bOff && i == Li.MouseOverIndex && Li.MouseOverXIndex == 1, bOff));
		}
		TX += ClipW + Li.ButtonSpacing;
		if ( i < Li.FillPriceStrings.Length )
		{
			C.StrLen(Li.FillPriceStrings[i], SW, SH);
			Put(C, Li.FillPriceStrings[i], TX + (FillW - SW) / 2.0, Y + (H - SH) / 2.0,
				ShopText(!bOff && i == Li.MouseOverIndex && Li.MouseOverXIndex == 2, bOff));
		}
	}
	else
	{
		bOff = ( PlayerOwner().Pawn != None && PlayerOwner().Pawn.ShieldStrength > 0 && Score < B.ItemAmmoCost )
			|| ( PlayerOwner().Pawn != None && PlayerOwner().Pawn.ShieldStrength <= 0 && Score < B.ItemCost )
			|| B.ItemAmmoCurrent >= B.ItemAmmoMax;
		if ( i < Li.FillPriceStrings.Length )
		{
			C.StrLen(Li.FillPriceStrings[i], SW, SH);
			Put(C, Li.FillPriceStrings[i], TX + (FillW - SW) / 2.0, Y + (H - SH) / 2.0,
				ShopText(!bOff && i == Li.MouseOverIndex && Li.MouseOverXIndex >= 1, bOff));
		}
	}
	C.SetDrawColor(255, 255, 255, 255);
}

// Товары: название и цена (у строки группы — «Группа оружия»); не хватает денег (CanBuys = 0) — приглушённо.
function DrawSale(Canvas C, KFBuyMenuSaleList Li, int i, float X, float Y, float W, float H, bool bSel, bool bPend)
{
	local float TX, TY, TH, SW, SH;
	local string S;
	local bool bOff, bHot;

	if ( Li == None || PlayerOwner() == None || PlayerOwner().PlayerReplicationInfo == None )
		return;
	if ( i < 0 || i >= Li.CanBuys.Length || i >= Li.PrimaryStrings.Length )
		return;
	Li.DrawInvItem(C, i, X, Y, W, H, bSel, bPend);
	TX = X;
	if ( Li.CanBuys[i] < 2 )
		TX += (H - Li.ItemSpacing) - 1;
	TY = Y + Li.ItemSpacing / 2.0 + 6;
	TH = H - 12;
	bOff = Li.CanBuys[i] == 0;
	bHot = i == Li.MouseOverIndex;
	// можно купить (CanBuys 1): рамка акцентом по строке, как в оригинале. Раньше её рисовала исходная отрисовка
	// строки, а мы подменили её своей и рамка пропала. Не хватает денег (0) — без рамки и приглушённо
	if ( Li.CanBuys[i] == 1 )
	{
		Rect(C, X + 1, Y + 1, W - 2, 2, RGBA(Accent.R, Accent.G, Accent.B, 230));
		Rect(C, X + 1, Y + H - 3, W - 2, 2, RGBA(Accent.R, Accent.G, Accent.B, 230));
		Rect(C, X + 1, Y + 1, 2, H - 2, RGBA(Accent.R, Accent.G, Accent.B, 230));
		Rect(C, X + W - 3, Y + 1, 2, H - 2, RGBA(Accent.R, Accent.G, Accent.B, 230));
	}
	C.Style = 1;
	C.StrLen(Li.PrimaryStrings[i], SW, SH);
	Put(C, Li.PrimaryStrings[i], TX + 0.2 * H, TY + (TH - SH) / 2, ShopText(bHot, bOff));
	if ( Li.CanBuys[i] < 2 )
	{
		if ( i < Li.SecondaryStrings.Length )
			S = Li.SecondaryStrings[i];
	}
	else
		S = GroupText;
	if ( S != "" )
	{
		C.StrLen(S, SW, SH);
		Put(C, S, TX - H + W - (SW + 0.2 * H), TY + (TH - SH) / 2, ShopText(bHot, bOff || Li.CanBuys[i] > 1));
	}
	C.SetDrawColor(255, 255, 255, 255);
}

defaultproperties
{
}
