// The optional Sunrise adapter is loaded only when a Sunrise HUD is present.
class MHHealthReader extends Object abstract;

static function Draw(PlayerReplicationInfo PRI, Canvas C);

static function PrepareHUD(HUDKillingFloor H);
static function DrawExtras(HUDKillingFloor H, Canvas C);
static function DrawScreenFlash(HUDKillingFloor H, Canvas C);

static function int StatCount(GUIComponent List);
static function bool ReadStat(GUIComponent List, int Index, out string Label, out int Value, out byte Format);

static function bool HasLevelProgress(HUD H, PlayerReplicationInfo PRI)
{
	return false;
}

// Older/missing optional adapters retain the existing safe HUD fallback.
static function bool HasDecapCounter(PlayerReplicationInfo PRI)
{
	return true;
}
