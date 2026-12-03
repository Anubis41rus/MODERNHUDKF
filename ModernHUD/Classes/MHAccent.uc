// Смена акцента меню на ходу, без перезапуска игры.
// Ванильные акцентные текстуры (KF_InterfaceArt_tex/InterfaceArt_tex, группа Menu) запечены в пакеты игры одним
// цветом (menu_tex_build.py). Все 5 цветов этих текстур лежат в ModernHUD.u: ModernHUD.Accent.<акцент>_<имя>
// (MHAccentTex, tools\menu_accent_pack.py). Здесь картинки подменяются по имени:
//  - в стилях (Images[] каждого стиля из DefaultStyleNames, через GetStyle) — кнопки, вкладки, рамки окон, флажки;
//  - в элементах открытой страницы, которые берут текстуры напрямую: GUIImage.Image, подсветка выбранного перка
//    (KFPerkSelectList, и наследник Sunrise), строки магазина (KFBuyMenuInvList/SaleList), быстрый выбор перка.
// Вызовы: MHKeeper — при старте, при смене страницы и раз в секунду (новые строки списков); MHHudTab1 — по клику.
class MHAccent extends Object;

var string Applied;        // акцент, уже подставленный в стили (default)
var array<string> Miss;    // имена ванильных текстур, которых нет среди акцентных (не искать повторно)

// Наша текстура того же имени для акцента A, если M — акцентная текстура меню (ванильная или наша любого цвета).
static function Material Swap(Material M, string A)
{
	local Object G, P;
	local Material N;
	local int i, k;
	local string Base;

	if ( M == None )
		return None;
	G = M.Outer;
	if ( G == None )
		return None;
	P = G.Outer;
	if ( P == None )
		return None;
	Base = string(M.Name);
	if ( string(P.Name) ~= "ModernHUD" && string(G.Name) ~= "Accent" )
	{
		// наша: <акцент>_<имя>
		k = InStr(Base, "_");
		if ( k < 0 || Left(Base, k) ~= A )
			return None;   // уже нужного цвета
		Base = Mid(Base, k + 1);
	}
	else if ( !(string(G.Name) ~= "Menu" && (string(P.Name) ~= "KF_InterfaceArt_tex" || string(P.Name) ~= "InterfaceArt_tex")) )
		return None;
	// у ванильной текстуры, которой нет среди акцентных (Button, Thin_border…), загрузка вернёт None
	for ( i = 0; i < default.Miss.Length; i++ )
		if ( default.Miss[i] == Base )
			return None;
	N = Material(DynamicLoadObject("ModernHUD.Accent." $ A $ "_" $ Base, class'Material', true));
	if ( N == None )
		default.Miss[default.Miss.Length] = Base;
	return N;
}

static function bool IsAccent(string S)
{
	return S ~= "red" || S ~= "yellow" || S ~= "blue" || S ~= "pink" || S ~= "white";
}

static function string Current()
{
	if ( IsAccent(class'MHMenu'.default.Accent) )
		return Locs(class'MHMenu'.default.Accent);
	return "red";
}

// Стили: при старте и при смене акцента (дёшево повторять — уже подменённое пропускается).
static function ApplyStyles(GUIController C)
{
	local int i, j, Cnt;
	local class<GUIStyles> SC;
	local GUIStyles S;
	local GUI.eFontScale FS;
	local Material N;
	local string A;

	if ( C == None )
		return;
	A = Current();
	// StyleStack у контроллера protected — идём по именам классов стилей и берём стиль по KeyName
	for ( i = 0; i < C.DefaultStyleNames.Length; i++ )
	{
		SC = class<GUIStyles>(DynamicLoadObject(C.DefaultStyleNames[i], class'Class', true));
		if ( SC == None )
			continue;
		S = C.GetStyle(SC.default.KeyName, FS);
		if ( S == None )
			continue;
		for ( j = 0; j < 5; j++ )
		{
			N = Swap(S.Images[j], A);
			if ( N != None )
			{
				S.Images[j] = N;
				Cnt++;
			}
		}
	}
	if ( default.Applied != A )
		Log("ModernHUD: accent " $ A $ ", style images " $ Cnt);
	default.Applied = A;
}

// Элементы страницы и вложенных панелей.
static function ApplyTree(GUIComponent Root)
{
	local int i;
	local GUIMultiComponent MC;
	local string A;

	if ( Root == None )
		return;
	A = Current();
	ApplyOne(Root, A);
	MC = GUIMultiComponent(Root);
	if ( MC != None )
		for ( i = 0; i < MC.Controls.Length; i++ )
			ApplyTree(MC.Controls[i]);
}

static function ApplyOne(GUIComponent C, string A)
{
	local Material N;
	local KFPerkSelectList PL;
	local KFBuyMenuInvList IL;
	local KFBuyMenuSaleList SL;
	local KFQuickPerkSelect QP;
	local int k;

	if ( GUIImage(C) != None )
	{
		N = Swap(GUIImage(C).Image, A);
		if ( N != None )
			GUIImage(C).Image = N;
	}
	// стили не из DefaultStyleNames (свои у Sunrise: магазин, профиль) — их картинки тоже
	if ( C.Style != None )
		for ( k = 0; k < 5; k++ )
		{
			N = Swap(C.Style.Images[k], A);
			if ( N != None )
				C.Style.Images[k] = N;
		}
	// рамки секций (профиль Sunrise, лобби): материалы самой секции, не стиль — оставались запечённого цвета
	if ( GUISectionBackground(C) != None )
	{
		N = Swap(GUISectionBackground(C).HeaderTop, A);
		if ( N != None )
			GUISectionBackground(C).HeaderTop = N;
		N = Swap(GUISectionBackground(C).HeaderBar, A);
		if ( N != None )
			GUISectionBackground(C).HeaderBar = N;
		N = Swap(GUISectionBackground(C).HeaderBase, A);
		if ( N != None )
			GUISectionBackground(C).HeaderBase = N;
	}
	PL = KFPerkSelectList(C);
	if ( PL != None )
	{
		N = Swap(PL.SelectedPerkBackground, A);
		if ( Texture(N) != None )
			PL.SelectedPerkBackground = Texture(N);
		N = Swap(PL.SelectedInfoBackground, A);
		if ( Texture(N) != None )
			PL.SelectedInfoBackground = Texture(N);
	}
	IL = KFBuyMenuInvList(C);
	if ( IL != None )
	{
		N = Swap(IL.SelectedItemBackgroundLeft, A);
		if ( Texture(N) != None )
			IL.SelectedItemBackgroundLeft = Texture(N);
		N = Swap(IL.SelectedItemBackgroundRight, A);
		if ( Texture(N) != None )
			IL.SelectedItemBackgroundRight = Texture(N);
		// кнопки «пополнить» под мышью (button_Highlight) — были розовыми при любом акценте (автор, 03.11)
		N = Swap(IL.HoverButtonBackground, A);
		if ( Texture(N) != None )
			IL.HoverButtonBackground = Texture(N);
	}
	SL = KFBuyMenuSaleList(C);
	if ( SL != None )
	{
		N = Swap(SL.SelectedItemBackgroundLeft, A);
		if ( Texture(N) != None )
			SL.SelectedItemBackgroundLeft = Texture(N);
		N = Swap(SL.SelectedItemBackgroundRight, A);
		if ( Texture(N) != None )
			SL.SelectedItemBackgroundRight = Texture(N);
	}
	QP = KFQuickPerkSelect(C);
	if ( QP != None )
	{
		N = Swap(QP.CurPerkBack, A);
		if ( Texture(N) != None )
			QP.CurPerkBack = Texture(N);
	}
}

// Всё сразу: стили и открытая страница (клик по квадратику акцента).
static function ApplyAll(GUIController C)
{
	ApplyStyles(C);
	if ( C != None )
		ApplyTree(C.ActivePage);
}

defaultproperties
{
}
