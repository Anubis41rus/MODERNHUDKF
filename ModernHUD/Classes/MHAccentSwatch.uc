// Квадратик цвета акцента во вкладке «Интерфейс» (MHHudTab1). Рисуется сам (OnDraw), выбранный — в белой рамке,
// под мышью — в серой.
class MHAccentSwatch extends GUIButton;

var Color SwColor;
var int Index;
var bool bPicked;

function bool SwDraw(Canvas C)
{
	local float X, Y, W, H, B;

	X = ActualLeft();
	Y = ActualTop();
	W = ActualWidth();
	H = ActualHeight();
	C.Style = 1;    // STY_Normal
	if ( bPicked || MenuState == MSAT_Watched )
	{
		B = 2;
		if ( bPicked )
			C.SetDrawColor(255, 255, 255, 255);
		else
			C.SetDrawColor(140, 140, 146, 255);
		C.SetPos(X - B, Y - B);
		C.DrawTile(Texture'Engine.WhiteSquareTexture', W + 2 * B, H + 2 * B, 0, 0, 2, 2);
		C.SetDrawColor(10, 10, 12, 255);
		C.SetPos(X - 1, Y - 1);
		C.DrawTile(Texture'Engine.WhiteSquareTexture', W + 2, H + 2, 0, 0, 2, 2);
	}
	C.DrawColor = SwColor;
	C.SetPos(X, Y);
	C.DrawTile(Texture'Engine.WhiteSquareTexture', W, H, 0, 0, 2, 2);
	return true;
}

defaultproperties
{
	OnDraw=SwDraw
	StyleName="NoBackground"
	bNeverFocus=true
	bBoundToParent=true
	bScaleToParent=true
}
