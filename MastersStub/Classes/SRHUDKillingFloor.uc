// Compile-time declarations only. The actual HUD stays owned by Sunrise.
class SRHUDKillingFloor extends SRHUDBase;

var bool bRadarOverlayEnabled, bRadarCreationFailed;
var RadarOverlay MyRadarHUD;
var ClientPerkRepLink ClientRep;

function bool CanUseRadar();
function CreateRadarHUD();
function DrawWeaponCaseLabels(Canvas C);
function RenderFlash(Canvas C);
