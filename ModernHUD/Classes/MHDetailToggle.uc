// Keep graphics controls, KF's pending values and the actual config object in sync.
// Kept in MHSettingsLook.Skins so the delegate owner survives garbage collection.
class MHDetailToggle extends MHSkin;

var KFTab_DetailSettings Detail;
var moCheckBox Option;
var string ConfigKey, StateKey;
var byte OwnerKind; // 0: viewport client, 1: renderer, 2: player, 3: human pawn
var bool bInvert, bChanging;

delegate OriginalChange(GUIComponent Sender);
delegate OriginalLoad(GUIComponent Sender, string Value);

static function Bind(MHSettingsLook Look, KFTab_DetailSettings D, moCheckBox Ch,
    string Key, string PendingKey, optional bool Invert, optional byte ConfigOwner)
{
    local int i;
    local MHDetailToggle S;

    if ( Look == None || D == None || Ch == None )
        return;
    for ( i = 0; i < Look.Skins.Length; i++ )
    {
        S = MHDetailToggle(Look.Skins[i]);
        if ( S != None && S.Option == Ch )
            return;
    }
    S = new class'MHDetailToggle';
    S.L = Look;
    S.T = Ch;
    S.Detail = D;
    S.Option = Ch;
    S.ConfigKey = Key;
    S.StateKey = PendingKey;
    S.OwnerKind = ConfigOwner;
    S.bInvert = Invert;
    S.OriginalChange = Ch.OnChange;
    S.OriginalLoad = Ch.OnLoadINI;
    Look.Skins[Look.Skins.Length] = S;
    Ch.OnChange = S.Changed;
    Ch.OnLoadINI = S.Loaded;
    // The first scan happens after KF has already opened/loaded the controls.
    // Subsequent opens of a cached page come through Loaded instead.
    S.LoadCurrent();
}

function Loaded(GUIComponent Sender, string Value)
{
    local bool WasChanging;

    WasChanging = bChanging;
    bChanging = true;
    OriginalLoad(Sender, Value);
    bChanging = WasChanging;
    if ( Sender == Option && !bChanging )
        LoadCurrent();
}

function LoadCurrent()
{
    local bool Value;
    local int Stored;

    if ( L == None || Detail == None || Option == None || bChanging )
        return;
    Stored = L.ReadGraphicsToggle(Detail, ConfigKey, OwnerKind);
    if ( Stored < 0 )
        return;
    Value = bool(Stored);
    if ( bInvert )
        Value = !Value;
    bChanging = true;
    Option.SetComponentValue(Value, true);
    SetPending(Value, true);
    if ( Option == Detail.ch_Decals )
        Detail.UpdateDecalStay();
    bChanging = false;
    Log("ModernHUD: graphics load " $ ConfigKey $ " checked=" $ int(Value));
}

// Initialization sets both KF's current and saved baseline; ordinary changes
// keep the old baseline so native SaveSettings retains its reset/post-FX work.
function SetPending(bool Value, optional bool Baseline)
{
    if ( Detail == None || StateKey == "" )
        return;
    Detail.SetPropertyText(StateKey, string(int(Value)));
    if ( Baseline )
        Detail.SetPropertyText(StateKey $ "D", string(int(Value)));
}

function SyncPending()
{
    if ( Option != None )
        SetPending(Option.IsChecked());
}

function Commit()
{
    local bool Value;

    if ( L == None || Detail == None || Option == None )
        return;
    Value = Option.IsChecked();
    SetPending(Value);
    if ( bInvert )
        Value = !Value;
    L.ApplyGraphicsToggle(Detail, ConfigKey, OwnerKind, Value);
}

function Changed(GUIComponent Sender)
{
    local bool bApply;

    if ( bChanging )
        return;
    bChanging = true;
    // Init/load and preset population may deliberately suppress notifications.
    bApply = Detail != None && Option != None && Sender == Option;
    if ( bApply )
        bApply = !Detail.bIgnoreChange && !Option.bIgnoreChange
            && Option.Controller != None && Option.Controller.bCurMenuInitialized;
    OriginalChange(Sender);
    if ( bApply && L != None )
        Commit();
    bChanging = false;
}
