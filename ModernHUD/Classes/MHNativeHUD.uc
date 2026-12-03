// Enum constants are inherited from Actor. Keep this typed adapter separate
// from MHOverlay (an Interaction); this abstract HUD is never spawned.
class MHNativeHUD extends HUDKillingFloor abstract;

static function Modulated(HUDKillingFloor H)
{
	H.PassStyle = STY_Modulated;
}

static function Alpha(HUDKillingFloor H)
{
	H.PassStyle = STY_Alpha;
}

static function NoStyle(HUDKillingFloor H)
{
	H.PassStyle = STY_None;
}
