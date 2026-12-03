// Read-only presentation selectors for stock KF and the current Sunrise HUD.
// IsA preserves the server's subclass checks without a compiled Mswp dependency.
// Numeric values are still supplied by the original HUD widgets.
class MHAmmoData extends Object;

// 1 = Pyramid Head (alt + sprint), 2 = Tyrant (alt), 3 = Tyrant phase 3 (alt + fatality).
static function byte PawnAbility(Pawn P)
{
    if ( P == None )
        return 0;
    if ( P.IsA('PlayerPyramidHeadDKDT') )
        return 1;
    if ( P.IsA('PlayerTyrantPhase3DT') )
        return 3;
    if ( P.IsA('PlayerTyrantPhase1DT') || P.IsA('PlayerTyrantPhase2DT') )
        return 2;
    return 0;
}

// 1 = teleport, 2 = special attack, 3 = welder, 4 = syringe, 0 = no charge row.
// Mirrors the perk gates and priority in current SRHUDKillingFloor.DrawHudPassA.
static function byte WeaponCharge(Pawn P, KFPlayerReplicationInfo PRI)
{
    local Weapon W;
    local name Perk;
    local bool bBerserker, bPhantom;

    if ( P == None || P.Weapon == None )
        return 0;
    W = P.Weapon;
    if ( PRI != None && PRI.ClientVeteranSkill != None )
        Perk = PRI.ClientVeteranSkill.Name;
    bBerserker = Perk == 'SRVetBerserker' || Perk == 'SRVetBerserkerHZD';
    bPhantom = Perk == 'SRVetPhantom' || Perk == 'SRVetPhantomHZD';

    if ( W.IsA('NewSyringe') || W.IsA('Syringe') )
        return 4;
    if ( W.IsA('KhukuriLLI') || W.IsA('KukriFLLI') || W.IsA('RelicLLI')
        || W.IsA('CrossLLI') || W.IsA('AN94KnifeSA') || W.IsA('SKLLI') || W.IsA('KnifeLeonLLI') )
        return 1;
    if ( bBerserker && (W.IsA('AxeM') || W.IsA('ChainSawG') || W.IsA('ChainsawForLLI')
        || W.IsA('FireDragon') || W.IsA('ninjato') || W.IsA('AvengerLLIM') || W.IsA('AvengerLLIW')
        || W.IsA('Sulfuras') || W.IsA('FrostSword') || W.IsA('RomashkaLLI') || W.IsA('InfernoLLI')
        || W.IsA('RebellionSword') || W.IsA('SledgeHeiferLLI') || W.IsA('Dildo')
        || W.IsA('SouldrinkerLLI') || W.IsA('GodsChildLLI') || W.IsA('HidansScytheLLI')
        || W.IsA('Fleshpounders') || W.IsA('StaticStrikersLLI') || W.IsA('HallebardeLLI')
        || W.IsA('ZamorakLLI') || W.IsA('InfernoALLI') || W.IsA('EmpireSword')
        || W.IsA('PurifierSword') || W.IsA('TsuguriLLI') || W.IsA('MurasamaDT')
        || W.IsA('KatanaKF2DT') || W.IsA('EbBulava')) )
        return 1;
    if ( W.IsA('RedKnifeLLI') || W.IsA('MagmaKnifeLLI') || W.IsA('CyberKnifeLLI')
        || W.IsA('CombatLLI') || W.IsA('OmniBlade') || W.IsA('CucumberLLI')
        || W.IsA('VelesKnifeLLI') || W.IsA('Chainsword') || W.IsA('RozochkaLLI')
        || W.IsA('DaggerSwordDT') || W.IsA('EagleSwordLLI') || W.IsA('RunicBladeLLI')
        || W.IsA('TsukaLLI') || W.IsA('ScytheToxLLI') || W.IsA('FrostSwordM') )
        return 2;
    if ( (bBerserker || bPhantom) && (W.IsA('NinjatoInf') || W.IsA('Dagger')
        || W.IsA('OrgnumsDaggerLLI') || W.IsA('GreatswordLLIInf')
        || W.IsA('Ravager') || W.IsA('PyramidBladeLLI')) )
        return 2;
    if ( W.IsA('WelderEx') || W.IsA('WelderExP') || W.IsA('Welder') )
        return 3;
    return 0;
}

// These HUD branches draw one total/charge value, without BulletsInClipDigits.
// Sunrise and stock KF have slightly different explicit lists.
static function bool SingleAmmoValue(HUDKillingFloor H, Weapon W)
{
    if ( W == None )
        return false;
    if ( W.IsA('LAW') || W.IsA('Crossbow') || W.IsA('M79GrenadeLauncher') )
        return true;
    if ( H != None && H.IsA('SRHUDKillingFloor') )
        return W.IsA('LAWM') || W.IsA('RPG') || W.IsA('CrossbowM') || W.IsA('ForkLLI')
            || W.IsA('M79GrenadeLauncherM') || W.IsA('FireBombExplosive')
            || W.IsA('PipeBombSRExplosive') || W.IsA('PipeBombExplosiveA')
            || W.IsA('TacticalMineExplosive') || W.IsA('Selfdestruct')
            || W.IsA('AmmoBoxDTLLI') || W.IsA('RepairKitDTLLI')
            || W.IsA('HuskgunNew') || W.IsA('M79FGrenadeLauncher');
    return W.IsA('Crossbuzzsaw') || W.IsA('PipeBombExplosive')
        || W.IsA('SPGrenadeLauncher') || W.IsA('HuskGun');
}

// In stock/Sunrise the shell icon is next to reserve shells (SingleBulletIcon),
// while the left loaded count keeps BulletsInClipIcon. It is not a magazine.
static function bool ShellReserve(HUDKillingFloor H, Weapon W)
{
    if ( W == None )
        return false;
    if ( W.IsA('Shotgun') || W.IsA('BoomStick') || W.IsA('Winchester') )
        return true;
    if ( H == None || !H.IsA('SRHUDKillingFloor') )
        return W.IsA('BenelliShotgun');
    return W.IsA('ShotgunM') || W.IsA('BoomStickM') || W.IsA('WinchesterM')
        || W.IsA('toz34Shotgun') || W.IsA('Moss12Shotgun') || W.IsA('Protecta')
        || W.IsA('Rem870EC') || W.IsA('WMediShot') || W.IsA('WeldShot') || W.IsA('Ashot');
}

defaultproperties
{
}
