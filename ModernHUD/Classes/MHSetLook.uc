// Окно «Параметры» (KFSettingsPage) — всё, что относится только к нему: раскладка пунктов и их вид как в демке
// (HUD\mockup\menu_demo.html#set). Общее для окон с вкладками (заголовок, ряд вкладок, тёмная подложка) — в
// MHSettingsLook; он вызывает отсюда Setup (один раз) и Scan (при открытии и раз в секунду).
// Работу делает MHSetSkin: по помощнику на вкладку (раскладка секций в две колонки, подписи строк, блок ModernHUD)
// и по помощнику на каждый элемент (переключатель, выпадающий список, ползунок, «− +», поле ввода, таблица клавиш).
// Помощники лежат в L.Skins (MHSetSkin — наследник MHSkin), чтобы их не собрал GC.
// Строки с кириллицей — только в defaultproperties.
class MHSetLook extends Object;

// Один раз на страницу: L — общий вид окна (его Rect/Frame/Mix/F, массив Skins для своих помощников).
static function Setup(MHSettingsLook L, UT2K4SettingsPage P)
{
	// всё делает Scan: панели вкладок к этому моменту уже созданы, повторный вызов ничего не ломает
}

// При открытии и раз в секунду: новые вкладки получают помощника, всем своим помощникам делегаты назначаются заново
// (MHSettingsLook.ScanTree перед нами мог назначить свои отрисовки секциям и флажкам).
static function Scan(MHSettingsLook L, UT2K4SettingsPage P)
{
	local int i;
	local MHSetSkin S;
	local KFTab_DetailSettings D;

	if ( L == None || P == None || P.c_Tabs == None )
		return;
	for ( i = 0; i < P.c_Tabs.TabStack.Length; i++ )
		if ( P.c_Tabs.TabStack[i] != None && P.c_Tabs.TabStack[i].MyPanel != None )
		{
			if ( FindTab(L, P.c_Tabs.TabStack[i].MyPanel) == None )
				class'MHSetSkin'.static.MakeTab(L, P.c_Tabs.TabStack[i].MyPanel);
			D = KFTab_DetailSettings(P.c_Tabs.TabStack[i].MyPanel);
			if ( D != None )
			{
				class'MHDetailToggle'.static.Bind(L, D, D.ch_DecoLayers, "DecoLayers", "bFol");
				class'MHDetailToggle'.static.Bind(L, D, D.ch_Weather, "WeatherEffects", "bWeather");
				class'MHDetailToggle'.static.Bind(L, D, D.ch_Coronas, "Coronas", "bCorona");
				class'MHDetailToggle'.static.Bind(L, D, D.ch_Decals, "Decals", "bDecal");
				class'MHDetailToggle'.static.Bind(L, D, D.ch_Projectors, "Projectors", "bProj");
				class'MHDetailToggle'.static.Bind(L, D, D.ch_DynLight, "NoDynamicLights", "bDynLight", true);
				class'MHDetailToggle'.static.Bind(L, D, D.ch_HDR, "Bloom", "bHDR");
				class'MHDetailToggle'.static.Bind(L, D, D.ch_TripBuff, "UseTripleBuffering", "bTripBuff", false, 1);
				class'MHDetailToggle'.static.Bind(L, D, D.ch_VSync, "UseVSync", "bVSync", false, 1);
				class'MHDetailToggle'.static.Bind(L, D, D.ch_Trilinear, "UseTrilinear", "bTrilin", false, 1);
				class'MHDetailToggle'.static.Bind(L, D, D.ch_Textures, "DetailTextures", "bTexture", false, 1);
				class'MHDetailToggle'.static.Bind(L, D, D.ch_ForceFSAAScreenshotSupport, "ForceFSAAScreenshotSupport", "bForceFSAAScreenshotSupport", false, 1);
				class'MHDetailToggle'.static.Bind(L, D, D.ch_WideScreen, "bUseTrueWideScreenFOV", "bWideScreen", false, 2);
				class'MHDetailToggle'.static.Bind(L, D, D.ch_MotionBlur, "bUseBlurEffect", "bMotionBlur", false, 3);
			}
		}
	for ( i = 0; i < L.Skins.Length; i++ )
	{
		S = MHSetSkin(L.Skins[i]);
		if ( S != None )
			S.Hook();
	}
}

static function MHSetSkin FindTab(MHSettingsLook L, GUIComponent Pn)
{
	local int i;
	local MHSetSkin S;

	for ( i = 0; i < L.Skins.Length; i++ )
	{
		S = MHSetSkin(L.Skins[i]);
		if ( S != None && S.IsTabOf(Pn) )
			return S;
	}
	return None;
}

defaultproperties
{
}
