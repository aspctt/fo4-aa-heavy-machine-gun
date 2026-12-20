Scriptname AA_HMG_SeeThroughScopesScript extends Quest
{Shows the night vision image space while the player aims through the Heavy Machine Gun's night
vision combat scope.}

; Vanilla night vision scopes get their green look from the zoom data's image space, and the game
; only applies it to overlay scopes. The combat scope has no overlay, so this applies the same
; image space itself between the player's sightedStateEnter and sightedStateExit animation events,
; the events See-Through Scopes' own controller listens to. The combat scope mod adds a keyword so
; the equipped weapon can be told apart with WornHasKeyword, which sees keywords that mods add to
; a weapon (See-Through Scopes relies on that too). The recon combat scope needs none of this:
; like See-Through Scopes' own recon combat scopes, it shows a ripple in its mesh instead.

;-------------------------------------------- Properties --------------------------------------------

Group Scopes
	Keyword Property NightVisionKeyword Auto Const Mandatory
	{Added by the night vision combat scope mod.}
	ImageSpaceModifier Property NightVisionImageSpace Auto Const Mandatory
	{zd_ScopeNightVision, which vanilla's night vision zoom data uses.}
EndGroup

;--------------------------------------------- Constants ---------------------------------------------

string AimStartEvent = "sightedStateEnter" const
string AimStopEvent = "sightedStateExit" const

;---------------------------------------------- State ----------------------------------------------

; Whether this script applied the image space and has not removed it yet
bool IsImageSpaceApplied

;-------------------------------------------- Functions --------------------------------------------

; Animation event registrations end when the player's 3D is rebuilt (loading a save, power
; armor), so this runs again on every load and equip. Registering twice is harmless.
Function RegisterForAiming()
	Actor Player = Game.GetPlayer()
	RegisterForAnimationEvent(Player, AimStartEvent)
	RegisterForAnimationEvent(Player, AimStopEvent)
EndFunction

Function ApplyNightVision()
	If !Game.GetPlayer().WornHasKeyword(NightVisionKeyword)
		Return
	EndIf

	; Never stack two, should a stop event ever go missing
	RemoveNightVision()
	NightVisionImageSpace.Apply()
	IsImageSpaceApplied = true
EndFunction

Function RemoveNightVision()
	If !IsImageSpaceApplied
		Return
	EndIf
	NightVisionImageSpace.Remove()
	IsImageSpaceApplied = false
EndFunction

;--------------------------------------------- Events ---------------------------------------------

Event OnQuestInit()
	Actor Player = Game.GetPlayer()
	RegisterForRemoteEvent(Player, "OnPlayerLoadGame")
	RegisterForRemoteEvent(Player, "OnItemEquipped")
	RegisterForAiming()
EndEvent

Event Actor.OnPlayerLoadGame(Actor akSender)
	; A save made while aiming keeps the flag but not the image space
	IsImageSpaceApplied = false
	RegisterForAiming()
EndEvent

Event Actor.OnItemEquipped(Actor akSender, Form akBaseObject, ObjectReference akReference)
	RegisterForAiming()
EndEvent

Event OnAnimationEvent(ObjectReference akSource, string asEventName)
	If asEventName == AimStartEvent
		ApplyNightVision()
	ElseIf asEventName == AimStopEvent
		RemoveNightVision()
	EndIf
EndEvent

Event OnAnimationEventUnregistered(ObjectReference akSource, string asEventName)
	RegisterForAiming()
EndEvent
