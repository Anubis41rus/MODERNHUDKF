class MHCrosshairPreview extends GUIButton;

function bool PreviewDraw(Canvas C)
{
	local float X, Y, W, H;
	local float OldX, OldY, OldYL;
	local byte OldStyle;
	local color OldColor;

	X = ActualLeft();
	Y = ActualTop();
	W = ActualWidth();
	H = ActualHeight();
	OldX = C.CurX;
	OldY = C.CurY;
	OldYL = C.CurYL;
	OldStyle = C.Style;
	OldColor = C.DrawColor;
	C.Style = 5;
	class'MHCrosshair'.static.Block(C, X, Y, W, H, class'Canvas'.static.MakeColor(18, 22, 26, 255));
	class'MHCrosshair'.static.DrawAt(C, X + W / 2, Y + H / 2, C.SizeY / 768.0);
	C.Style = OldStyle;
	C.DrawColor = OldColor;
	C.SetPos(OldX, OldY);
	C.CurYL = OldYL;
	return true;
}

defaultproperties
{
	OnDraw=PreviewDraw
	StyleName="NoBackground"
	bNeverFocus=true
	bBoundToParent=true
	bScaleToParent=true
	Hint="Предпросмотр прицела. В бою размер такой же."
}
