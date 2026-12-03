// Пустышка для обхода чистки KF при смене карты.
// UGameEngine::NotifyLevelChange (Engine.dll) удаляет все дополнения, чей класс не из пакетов
// Engine/KFMod/KFGUI, но после удаления не уменьшает счётчик и пропускает следующий элемент.
// Пустышка стоит перед худом/сторожем: её удаляют, а их пропускают. MHKeeper ставит пустышки заново.
class MHDummy extends Interaction;

defaultproperties
{
	bVisible=false
	bActive=false
	bRequiresTick=false
}
