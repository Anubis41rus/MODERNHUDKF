// Optional adapter: calls the actual Sunrise perk implementation, including overrides.
class MHServerHealth extends MHHealthReader;

static function int StatCount(GUIComponent List)
{
	local SRStatList Stats;

	Stats = SRStatList(List);
	if ( Stats == None )
		return 0;
	return Min(Stats.ProgressName.Length, Min(Stats.StatProgress.Length, Stats.DisplayFormat.Length));
}

static function bool ReadStat(GUIComponent List, int Index, out string Label, out int Value, out byte Format)
{
	local SRStatList Stats;

	Stats = SRStatList(List);
	if ( Stats == None || Index < 0 || Index >= Stats.ProgressName.Length
		|| Index >= Stats.StatProgress.Length || Index >= Stats.DisplayFormat.Length )
		return false;
	Label = Stats.ProgressName[Index];
	Value = Stats.StatProgress[Index];
	Format = Stats.DisplayFormat[Index];
	return true;
}

static function bool HasLevelProgress(HUD H, PlayerReplicationInfo PRI)
{
	local SRHUDKillingFloor SH;
	local KFPlayerReplicationInfo KP;

	SH = SRHUDKillingFloor(H);
	KP = KFPlayerReplicationInfo(PRI);
	return SH != None && SH.ClientRep != None && KP != None
		&& KP.ClientVeteranSkill != None
		&& KP.ClientVeteranSkillLevel + 1 < SH.ClientRep.MaximumLevel
		&& int(PRI.GetPropertyText("PrestigeLevel")) < 250;
}

static function PrepareHUD(HUDKillingFloor H)
{
	local SRHUDKillingFloor SH;
	local KFPlayerReplicationInfo PRI;
	local class<SRVeterancyTypes> Vet;

	SH = SRHUDKillingFloor(H);
	if ( SH == None || SH.PlayerOwner == None )
		return;
	PRI = KFPlayerReplicationInfo(SH.PlayerOwner.PlayerReplicationInfo);
	SH.HealthBarCutoffDist = SH.default.HealthBarCutoffDist;
	if ( PRI != None )
	{
		Vet = class<SRVeterancyTypes>(PRI.ClientVeteranSkill);
		if ( Vet != None )
			SH.HealthBarCutoffDist *= Vet.static.GetHUDCoiff(PRI);
	}
	// Same entitlement and failure latch as the current server DrawHUD.
	if ( SH.bRadarOverlayEnabled && SH.CanUseRadar() && !SH.bRadarCreationFailed )
	{
		if ( SH.MyRadarHUD == None )
		{
			SH.CreateRadarHUD();
			if ( SH.MyRadarHUD == None )
				SH.bRadarCreationFailed = true;
		}
		if ( SH.MyRadarHUD != None )
			SH.MyRadarHUD.bInvisible = false;
	}
	else if ( SH.MyRadarHUD != None )
		SH.MyRadarHUD.bInvisible = true;
}

static function DrawExtras(HUDKillingFloor H, Canvas C)
{
	local SRHUDKillingFloor SH;

	SH = SRHUDKillingFloor(H);
	if ( SH == None )
		return;
	SH.DrawWeaponCaseLabels(C);
}

static function DrawScreenFlash(HUDKillingFloor H, Canvas C)
{
	local SRHUDKillingFloor SH;

	SH = SRHUDKillingFloor(H);
	if ( SH != None )
		SH.RenderFlash(C);
}

static function bool HasDecapCounter(PlayerReplicationInfo PRI)
{
	local SRPlayerReplication SRPRI;
	local class<SRVeterancyTypes> Vet;

	SRPRI = SRPlayerReplication(PRI);
	if ( SRPRI == None )
		return false;
	Vet = class<SRVeterancyTypes>(SRPRI.ClientVeteranSkill);
	return Vet != None && Vet.static.DecapCountPerWave(SRPRI) > 0;
}

static function Draw(PlayerReplicationInfo PRI, Canvas C)
{
	local SRPlayerReplication SRPRI;
	local class<SRVeterancyTypes> Vet;

	SRPRI = SRPlayerReplication(PRI);
	if ( SRPRI == None || C == None )
		return;
	Vet = class<SRVeterancyTypes>(SRPRI.ClientVeteranSkill);
	if ( Vet != None )
		Vet.static.SESpecialHUDInfo(SRPRI, C);
}
