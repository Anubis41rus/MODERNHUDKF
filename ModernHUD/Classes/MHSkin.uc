// Помощник отрисовки одного элемента меню KF. У делегата OnDraw нет параметра «кто рисуется», поэтому на каждый
// элемент — свой объект: Target.OnDraw = Skin.Draw. Объекты держит MHSettingsLook (массив Skins), чтобы не собрал GC.
// Kind: 1 — секция (GUISectionBackground): тёмная панель, подпись заглавными;
//       2 — флажок (GUICheckBoxButton): переключатель как в демке;
//       3 — заголовок окна (GUIHeader): иконка, «ПАРАМЕТРЫ», подзаголовок, линия акцента;
//       4 — заголовок колонок таблицы (GUIMultiColumnListHeader);
//       5 — кнопка (GUIButton): иконка Ico и текст заглавными, bPrimary — залита акцентом;
//       6 — список серверов (UT2K4Browser_ServersList): строки рисует DrawRow (делегат OnDrawItem).
class MHSkin extends Object;

var GUIComponent T;
var int Kind;
var MHSettingsLook L;
var Material Ico;
var bool bPrimary;
var int Tone;           // 1 — золотая (SUNRISE PROJECT), 2 — опасная (Отключиться)

function bool Draw(Canvas C)
{
	if ( T == None || L == None )
		return false;
	C.Style = 5; // STY_Alpha
	switch ( Kind )
	{
		case 1: return L.DrawSection(C, GUISectionBackground(T));
		case 2: return L.DrawSwitch(C, GUICheckBoxButton(T));
		case 3: return L.DrawHeader(C, GUIHeader(T));
		case 4: return L.DrawColumns(C, GUIMultiColumnListHeader(T));
		case 5: return L.DrawButton(C, GUIButton(T), Ico, bPrimary, Tone);
		case 7: return L.DrawStatList(C, T);
		case 14: return L.DrawTeletype(C, GUIScrollText(T));
	}
	return false;
}

// Строка статистики Sunrise (SRStatList): свой вид вместо чёрного текста на сером (MHWinLook.DrawStatRow).
function DrawStat(Canvas C, int i, float X, float Y, float W, float H, bool bSelected, bool bPending)
{
	if ( T != None && MHWinLook(L) != None )
		MHWinLook(L).DrawStatRow(C, T, i, X, Y, W, H);
}

// Строка магазина (Kind 8 — инвентарь, 9 — товары): сервер рисует строку, MHShopLook — светлый текст поверх.
function DrawShop(Canvas C, int i, float X, float Y, float W, float H, bool bSelected, bool bPending)
{
	if ( T == None || MHShopLook(L) == None )
		return;
	if ( Kind == 8 )
		MHShopLook(L).DrawInv(C, KFBuyMenuInvList(T), i, X, Y, W, H, bSelected, bPending);
	else
		MHShopLook(L).DrawSale(C, KFBuyMenuSaleList(T), i, X, Y, W, H, bSelected, bPending);
}

// Строка списка перков (Kind 10): карточка — MHWinLook.DrawPerkRow.
function DrawPerk(Canvas C, int i, float X, float Y, float W, float H, bool bSelected, bool bPending)
{
	if ( T != None && MHWinLook(L) != None )
		MHWinLook(L).DrawPerkRow(C, T, i, X, Y, W, H, bSelected);
}

// Строка требований до следующего уровня (Kind 13): MHWinLook.DrawReqRow.
function DrawReq(Canvas C, int i, float X, float Y, float W, float H, bool bSelected, bool bPending)
{
	if ( T != None && L != None )
		L.DrawReqRow(C, T, i, X, Y, W, H);
}

// Строки игроков (11) и параметров (12) в браузере — MHSettingsLook.DrawDetRow.
function DrawDet(Canvas C, int i, float X, float Y, float W, float H, bool bSelected, bool bPending)
{
	if ( T != None && L != None )
		L.DrawDetRow(C, T, Kind, i, X, Y, W, H, bSelected);
}

function DrawRow(Canvas C, int i, float X, float Y, float W, float H, bool bSelected, bool bPending)
{
	if ( T != None && L != None )
		L.DrawServerRow(C, UT2K4Browser_ServersList(T), i, X, Y, W, H, bSelected);
}

defaultproperties
{
}
