state TRG_Tutorial_Intro
   description "TRG Tutorial Intro"
   letterbox -on
   mixevent TribeShortEvent 1
   text "You're a tribe" cinematics_trg!0x00000100
   nextState TRG_PlaceholderTutorial
end

state TRG_Tutorial_Herbivore
   description "TRG Herbivore Tutorial"
   letterbox -on
   mixevent TribeShortEvent 1
   text "Gather fruit." cinematics_trg!0x00000101
   nextState TRG_PlaceholderTutorial
end

state TRG_Tutorial_Carnivore
   description "TRG Carnivore Tutorial"
   letterbox -on
   mixevent TribeShortEvent 1
   text "Hunt animals." cinematics_trg!0x00000102
   nextState TRG_PlaceholderTutorial
end

state TRG_Tutorial_Omnivore
   description "TRG Omnivore Tutorial"
   letterbox -on
   mixevent TribeShortEvent 1
   text "Hunt and gather food." cinematics_trg!0x00000103
   nextState TRG_PlaceholderTutorial
end

state TRG_Tutorial_BuyATool
   description "TRG Buy-A-Tool Tutorial"
   letterbox -on
   mixevent TribeShortEvent 1
   text "Buy a tool." cinematics_trg!0x00000104
   nextState TRG_PlaceholderTutorial
end

state TRG_Tutorial_PlannerIntro
   description "TRG Tribe Planner Tutorial"
   letterbox -on
   mixevent TribeShortEvent 1
   text "Drag tools to buy them." cinematics_trg!0x00000105
   nextState TRG_PlaceholderTutorial
end

state TRG_Tutorial_GrabTool
   description "TRG Tool Tutorial"
   letterbox -on
   mixevent TribeShortEvent 1
   text "Click a tool to equip it." cinematics_trg!0x00000106
   nextState TRG_PlaceholderTutorial
end

state TRG_Tutorial_Mating
   description "TRG Mating Tutorial"
   letterbox -on
   mixevent TribeShortEvent 1
   text "Select two tribe members, then click hut to make babies." cinematics_trg!0x00000107
   nextState TRG_PlaceholderTutorial
end

state TRG_Tutorial_GoalExplanation
   description "TRG Goal Tutorial"
   letterbox -on
   mixevent TribeShortEvent 1
   text "Get population to 20 to evolve." cinematics_trg!0x00000108
   nextState TRG_PlaceholderTutorial
end

state TRG_PlaceholderTutorial
   addActor "Member1" playerSpecies
   startCamera -offset 10 -pitch -.1 -target "Member1" -noWait -duration 1 -sphere
   playAnimation "Member1" (0x03cdacc2) -noWait # _final/tribe/soc_idle_tool_rack
   mixevent TribeShortEvent 1
   wait -forButton
end

##################################
# First NPC Tribe Appearance

state TRG_PRE_FirstTribeAppears
   setExitState TRG_FirstTribeAppears_Done
   nextState TRG_FirstTribeAppears
   startEffect "fadeOutA" fade_to_black_quick -noWait
   wait -secs 1
end

state TRG_FirstTribeAppears
   letterbox -on
   startsound music_cin_trg_npcappear -escstop
   startCamera -target "npcHut" -targetOffset (0, 0, 0) -offset 35 -pitch -.01 -orient -fov .7 -heading -.25 -snap -noWait
   startEffect "fadeInA" fade_from_black_quick -noWait
   startVignette "Tribe" "Vignettes_Tribe!trg_start.prop" (0, 0, 0) -relative object "npcFire" -face object "Tribe" (0, 5, 0) -noWait
   nextState TRG_FirstTribeAppears1   
end

state TRG_FirstTribeAppears1
   startCamera -target "npcHut" -targetOffset (0, 0, 0) -pitch -.04 -offset 60 -fov .7 -orient -heading -.25 -duration 10 -noWait
   wait -secs 10
   nextState TRG_FirstTribeAppears2   
end


state TRG_FirstTribeAppears2
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState TRG_FirstTribeAppears3
end

state TRG_FirstTribeAppears3
   nextState TRG_FirstTribeAppears4
   text "TRG_FirstTribeAppears" cinematics_trg!0x0000010C
   wait -secs 1
end

state TRG_FirstTribeAppears4
  wait -forButton
end


state TRG_FirstTribeAppears_Done
   description "TRG_FirstTribeAppears_Done"
   sendMessage -id 0x056cf231  # move the tribe camera back
   wait -secs 1
end


# End First NPC Tribe Appearance
##################################

##################################
# Totem Pole

state TRG_TotemPole
   nextState TRG_TotemPole_Wait
   setExitState TRG_TotemPole_Esc
   letterbox -on
   pauseGame
   startEffect "fadeOutA" fade_to_black_quick -noWait
   wait -secs 1
end

state TRG_TotemPole_Wait
   nextState TRG_TotemPole_Wait2
   startEffect "fadeInA" fade_from_black_quick -noWait
   # note: the offset must be less than 50 for the model LOD
   startCamera -target "TotemPole" -targetOffset (0, 0, 0) -useRadius -offset 2.9 -orient -fov .7 -snap -noWait
end

state TRG_TotemPole_Wait2
   nextState TRG_TotemPole_Wait3
   startCamera -target "TotemPole" -targetOffset (0, 0, 2) -extraTargetOffset (0, 0, -1.25) -useRadius  -offset 2.9 -orient -duration 2.7 -fov .7
   wait -secs 2.7
end

state TRG_TotemPole_Wait3
   startsound sfx_trg_totemincoming
   startsound sfx_trg_totemsmack
   nextState TRG_TotemPole_Wait3b
   sendMessage -id 0x05cd5482 # notify TRG that the totem pole piece needs to be added
   disableEscExit
   wait -secs .7
end

state TRG_TotemPole_Wait3b
   nextState TRG_TotemPole_Wait4
   startEffect "dust" trg_place_tool_cin -target "TotemPole" -useRadius -offset (0, 0, 2.0) -extraOffset (0, 0, -2.5) -noWait
   wait -secs 1.5
end

state TRG_TotemPole_Wait4
   nextState TRG_TotemPole_Drop
   startCamera -target "TotemPole" -targetOffset (0, 0, 1.1) -useRadius  -offset 6.5 -orient -duration .5 -fov .7
end

state TRG_TotemPole_Drop
   nextState TRG_TotemPole_Pause
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
end

state TRG_TotemPole_Pause
   nextState TRG_TotemPole_Pause2
   textFromCode "TotemString"
   wait -secs 1
end

state TRG_TotemPole_Pause2
   nextState TRG_TotemPole_Done
   wait -forButton
end

state TRG_TotemPole_Done
   sendMessage -id 0x05cc2589 # notify TRG that the moment is done so it can save the game
end

state TRG_TotemPole_Done_Esc
   disableEscExit
   sendMessage -id 0x05cc2589 # notify TRG that the moment is done so it can save the game
   sendMessage -id 0x05cd5482 # notify TRG that the totem pole piece needs to be added
end

#----------------------------

state TRG_TotemPole_Esc
   disableEscExit
   sendMessage -id 0x05cd5482 # notify TRG that the totem pole piece needs to be added
   nextState TRG_TotemPole_Esc2
   wait -secs 1
end

state TRG_TotemPole_Esc2
   sendMessage -id 0x05cc2589 # notify TRG that the moment is done so it can save the game
end


# End Totem Pole
##################################

########################
# Upgrade Moment

state TRG_Upgrade
   description "TRG Upgrade"
   setExitState TRG_Upgrade_Done
   nextState TRG_Upgrade_FadeOut
   letterbox -on
   pauseGame
   wait -secs 1
end

state TRG_Upgrade_FadeOut
   description "TRG Upgrade FadeOut"
   nextState TRG_Upgrade_FadeIn
   startEffect "fadeToBlack" fade_to_black_quick -noWait
   wait -secs 1
end

state TRG_Upgrade_FadeIn
   description "TRG Upgrade FadeIn"
   nextState TRG_Upgrade_Play
   mixevent TribeLongEvent 1
   textFromCode "TRG_Upgrade_Text"
   unpauseGame
   startCamera -target "Tribe" -targetOffset (0, 0, 2.5) -offset 30 -pitch -.05 -orient -heading -0.35 -snap
   startEffect "fadeFromBlack" fade_from_black_quick
   wait -secs 3
end

state TRG_Upgrade_Play
   description "TRG Upgrade Play"
   nextState TRG_Upgrade_Done
   sendMessage -id 0x0575116e  # upgrade the player hut
   wait -forButton
end

state TRG_Upgrade_Done
   description "TRG Upgrade Done"
   textFromCode "TRG_Upgrade_Text"
   sendMessage -id 0x056cf231  # move the tribe camera back
   sendMessage -id 0x0575116e  # upgrade the player hut
   wait -secs 1
end

# End Upgrade Moment
########################

########################
# Hut Destroyed

state TRG_PRE_HutDestroyed
   setExitState TRG_HutDestroyed_Done
   nextState TRG_HutDestroyed
   startEffect "fadeOutA" fade_to_black_quick -noWait
   wait -secs 1
end

state TRG_HutDestroyed
   mixevent TribeLongEvent 1
   letterbox -on
   startCamera -target "npcHut" -targetOffset (0, 0, .25) -useRadius -useFootprint -offset 4 -pitch -.05 -orient -fov .7 -heading -.25 -snap -noWait
   startEffect "fadeInA" fade_from_black_quick -noWait
   #startVignette "Tribe" "Vignettes_Tribe!trg_start.prop" (0, 0, 0) -relative object "npcFire" -face object "Tribe" (0, 5, 0) -noWait
   nextState TRG_HutDestroyed1   
end

state TRG_HutDestroyed1
   startCamera -target "npcHut" -targetOffset (0, 0, .25) -useRadius -useFootprint -pitch -.05 -offset 8 -fov .7 -orient -heading -.25 -duration 10 -noWait
   wait -secs 7
   nextState TRG_HutDestroyed2
end

state TRG_HutDestroyed2
   startEffect "fadeOut" fade_to_black_1 -noWait
   wait -secs 2
   nextState TRG_HutDestroyed3
end

state TRG_HutDestroyed3
   pauseGame
   wait -secs .135
   nextState TRG_HutDestroyed4
end

state TRG_HutDestroyed4
   nextState TRG_HutDestroyed5
   text "TRG_HutDestroyed" cinematics_trg!0x0000010E
   wait -secs 1
end

state TRG_HutDestroyed5
  nextState TRG_HutDestroyed_Done
  wait -forButton
end

state TRG_HutDestroyed_Done
   disableEscExit
   description "TRG_HutDestroyed_Done"
   sendMessage -id 0x0420e32a # restart tribe
end

# End Hut Destroyed
########################

############################
# Population Destroyed

state TRG_PRE_PopDestroyed
   setExitState TRG_PopDestroyed_Done
   nextState TRG_PopDestroyed
   addActor "lastGuy" playerSpecies   
   startEffect "fadeOutA" fade_to_black_quick -noWait
   wait -secs 1
end

state TRG_PopDestroyed
   mixevent TribeLongEvent 1
   letterbox -on
   startCamera -target "TribeMember" -targetOffset (0, 0, .25) -offset 5.5 -pitch -.05 -useRadius -useFootprint -noWait -snap
   startEffect "fadeInA" fade_from_black_quick -noWait
   nextState TRG_PopDestroyedA
end

state TRG_PopDestroyedA
   startCamera -target "TribeMember" -targetOffset (0, 0, .25) -offset 7 -pitch -.05 -useRadius -useFootprint -noWait -duration 5
   wait -secs 5
   nextState TRG_PopDestroyedB
end

state TRG_PopDestroyedB
   startCamera -target "lastGuy" -targetOffset (0, 0, 1) -offset 5.5 -pitch -.05 -heading .5 -orient -useRadius -useFootprint -noWait -snap
   playAnimation "lastGuy" (0x05d5786b) -noWait
   wait -secs 1.75
   nextState TRG_PopDestroyedD
end

state TRG_PopDestroyedD
   startCamera -target "lastGuy" -targetOffset (0, 0, 0) -offset 20 -pitch -.2 -heading .5 -orient -useRadius -ease -useFootprint -noWait -duration 8
   wait -secs 5
   nextState TRG_PopDestroyed0
end

state TRG_PopDestroyed0
   startEffect "fadeOut" fade_to_black_1 -noWait
   wait -secs 2
   nextState TRG_PopDestroyed1   
end
   
state TRG_PopDestroyed1
   pauseGame
   wait -secs .135
   nextState TRG_PopDestroyed2
end

state TRG_PopDestroyed2
   nextState TRG_PopDestroyed3
   text "TRG_PopDestroyed" cinematics_trg!0x0000010F
   wait -secs 1
end

state TRG_PopDestroyed3
  nextState TRG_PopDestroyed_Done
  wait -forButton
end

state TRG_PopDestroyed_Done
   sendMessage -id 0x0420e32a # restart tribe
end

# End Population Destroyed
############################
