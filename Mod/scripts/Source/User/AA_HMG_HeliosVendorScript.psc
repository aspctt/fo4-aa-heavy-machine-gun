Scriptname AA_HMG_HeliosVendorScript extends Quest
{Sells the Helios once. From the required player level on, KL-E-O stocks one Helios until the
player buys it, then never again.}

; Vendor chests restock on their own schedule and drop anything a script added to them, so the
; Helios comes from two places. A leveled list holding only the Helios (from the required level)
; is injected into KL-E-O's own list, which rolls every entry on each restock, so every restock
; brings it back. Its chance of none is a global, set to 100 once the Helios is bought, the way
; vanilla switches Survival's antibiotic vendor lists. On top of that the Helios is added straight
; to the chest on location changes, so it shows up before the first restock.

;-------------------------------------------- Properties --------------------------------------------

Group Settings
	Weapon Property Helios Auto Const Mandatory
	{The Helios. AddItem builds it from its default object template, scope included.}
	ObjectReference Property VendorChest Auto Const Mandatory
	{The vendor's merchant chest: KL-E-O's in Goodneighbor, a persistent reference.}
	int Property RequiredLevel = 30 Auto Const
	{Player level from which the Helios is for sale.}
EndGroup

Group Restock
	LeveledItem Property VendorList Auto Const Mandatory
	{KL-E-O's own list in her chest (rolls every entry), used by no other vendor.}
	LeveledItem Property HeliosList Auto Const Mandatory
	{The list holding only the Helios, from the required level.}
	GlobalVariable Property HeliosChanceNone Auto Const Mandatory
	{The Helios list's chance of none: 0 while for sale, 100 once bought.}
EndGroup

;--------------------------------------------- Constants ---------------------------------------------

int RecheckTimerID = 1 const
float RecheckSeconds = 5.0 const
float SoldChanceNone = 100.0 const

;---------------------------------------------- State ----------------------------------------------

; Set once the Helios list sits in KL-E-O's list. A save that ran an earlier version of this script
; never injected it, so the injection happens lazily rather than only in OnQuestInit.
bool IsListInjected = false

;---------------------------------------------- Events ----------------------------------------------

Event OnQuestInit()
	Actor PlayerRef = Game.GetPlayer()

	; Only Helios additions reach OnItemAdded, so it never runs for anything else the player picks up
	AddInventoryEventFilter(Helios)
	RegisterForRemoteEvent(PlayerRef, "OnItemAdded")
	RegisterForRemoteEvent(PlayerRef, "OnLocationChange")
	Restock()
EndEvent

Event Actor.OnLocationChange(Actor akSender, Location akOldLoc, Location akNewLoc)
	Restock()
	StartTimer(RecheckSeconds, RecheckTimerID)
EndEvent

Event OnTimer(int aiTimerID)
	if aiTimerID == RecheckTimerID
		Restock()
	endif
EndEvent

Event ObjectReference.OnItemAdded(ObjectReference akSender, Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	; Only a Helios that left KL-E-O's chest counts as bought. One from anywhere else, such as the
	; console, leaves the sale open: it arrives while the chest still holds its own, or before the
	; player is high enough level for the chest to hold one at all.
	bool WasBought = akSourceContainer == VendorChest || VendorChest.GetItemCount(Helios) == 0
	if !WasBought || Game.GetPlayer().GetLevel() < RequiredLevel
		return
	endif

	HeliosChanceNone.SetValue(SoldChanceNone)
	UnregisterForAllEvents()
	CancelTimer(RecheckTimerID)
	Stop()
EndEvent

;--------------------------------------------- Functions ---------------------------------------------

; Makes sure KL-E-O's list carries the Helios list, then puts one Helios in her chest once the
; player is high enough level, unless it was bought or one is already there
Function Restock()
	if HeliosChanceNone.GetValue() >= SoldChanceNone
		return
	endif

	if !IsListInjected
		VendorList.AddForm(HeliosList, 1, 1)
		IsListInjected = true
	endif

	if Game.GetPlayer().GetLevel() < RequiredLevel || VendorChest.GetItemCount(Helios) > 0
		return
	endif

	VendorChest.AddItem(Helios, 1, abSilent = true)
EndFunction
