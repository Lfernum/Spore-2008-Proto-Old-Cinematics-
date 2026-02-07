state TRG2CVG_PreEditor
   setExitState TRG2CVG_PreEditor_end
   startEffect "fadeOutA" fade_to_black_quick -noWait
   addActor "Chieftain" avatar
   moveActor "Chieftain" (14, 14, 0) -relative object "TribeFire" -face object  "TribeHut" (0, 0, 0) -snap
   wait -secs 1
   clearAreaAroundObject "TribeFire" 100.0 -objects -animals -snap
   nextState TRG2CVG_PreEditor2
end

state TRG2CVG_PreEditor2
   playAnimation "Chieftain" (0x05ca7e18) -noWait
   startVignette "Chieftain" "Vignettes_Tribe!trg_city.prop" (1, 5, 0) -relative actor "Chieftain" -face object "TribeHut" (20, 25, 0) -noWait
   mixevent trg_to_civ_start 1
   letterbox -on
   startEffect "fadeInA" fade_from_black_quick -noWait
   startcamera -offset 6 -targetOffset (0, 1, 1.25) -useRadius -useFootprint -pitch -.07 -heading 0 -orient -target "Chieftain" -noWait -snap 
   wait -secs 2.5
   nextState TRG2CVG_PreEditor3
end

state TRG2CVG_PreEditor3
   startcamera -offset 25 -targetOffset (0, 5, 1.5) -pitch -.07 -heading 0 -orient -target "Chieftain" -noWait -duration .5
   wait -secs 3
   nextState TRG2CVG_PreEditor4
end

state TRG2CVG_PreEditor4
   startcamera -offset 30 -targetOffset (0, 0, 3.25) -target "TribeHut" -anchored -noWait -duration 5
   wait -secs 5
   nextState TRG2CVG_PreEditor_freeze1
end

######

state TRG2CVG_PreEditor_freeze1
   disableEscExit
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState TRG2CVG_PreEditor_freeze2
end

state TRG2CVG_PreEditor_freeze2
   text "Time to upgrade your hut to a city hall." cinematics_cvg!0x0000010A
   nextState TRG2CVG_PreEditor_freeze3
   wait -secs 1.0
end

state TRG2CVG_PreEditor_freeze3
  wait -forButton
  nextState TRG2CVG_PreEditor_end
end

######

state TRG2CVG_PreEditor_end
   disableEscExit
   unpauseGame
   text -hide
   wait -secs 1
   startEffect "fadeOutB" fade_to_black_quick -noWait
end

#----------------------------------
# Setup
state TRG2CVG_ShowCityHall
   letterbox -on
   setExitState TRG2CVG_END
   startEffect "fadeFromBlack" fade_from_black_1 -noWait
   addActor "Chieftain" avatar -initialRelativePosition object "TRGCityHallLocation"  (0, 125, 0)   
   nextstate TRG2CVG_Setup
   mixevent ducksfx 1
   startsound music_trg_to_civ_start
end

state TRG2CVG_Setup
   moveActor "Chieftain" (0, 25, 0) -relative object "TRGCityHallLocation" -face object  "TRGCityHallLocation" (0, 30, 0) -snap
   addObject "GroupMarker" -initialRelativePosition object "TRGCityHallLocation" (0, 29, 0) -face actor "Chieftain" (0, 0, 0)
   startVignette "Chieftain" "Vignettes_Tribe!t2c_vignette.prop" (0, 0, 0) -relative object "GroupMarker" -face object "GroupMarker" (-2, 0, 0) -noWait
   clearAreaAroundObject "TRGCityHallLocation" 200.0 -objects -animals -citizens -snap
   nextstate TRG2CVG_SetupB
end

state TRG2CVG_SetupB
   pauseGame       
   playAnimation "Chieftain" (0x0551634f 0x05516450 0x0551664b 0x055169a4) -noWait 
   # startEffect "upgrade" tribeUpgrade -target "TRGCityHallLocation" -noWait
   startCamera -target "TRGCityHallLocation" -targetOffset (0, 0, .75) -useRadius -useFootprint -offset 4 -pitch 0 -orient -fov 1 -heading 0.5 -snap -noWait
   nextstate TRG2CVG_A
end

state TRG2CVG_A
   nextstate TRG2CVG_B
   startCamera -target "TRGCityHallLocation" -targetOffset (0, 0, .15) -useRadius -useFootprint -offset 4 -pitch 0 -heading 0.5 -fov 1 -duration 5 -noWait
   wait -secs 5 #5
end

#----------------------------
# Chieftain speaks, crowd reacts
state TRG2CVG_B
   unpauseGame
   nextstate TRG2CVG_B1
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 8 -pitch -.01 -orient -fov .65 -heading 0.5 -snap -noWait
end

state TRG2CVG_B1
   nextstate TRG2CVG_C
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 14 -pitch -.01 -orient -fov .7 -heading 0.5 -noWait -duration 15
   wait -secs 6.5
end

#----------------------------
# First guy suggests something awesome, followed by applause
state TRG2CVG_C
   startCamera -target "GroupMarker" -targetOffset (.75, 0, 1) -offset 8 -pitch -.04 -fov .65 -orient -heading 0.5 -snap -noWait  -useFootprint -useRadius -radiusTarget "Chieftain" 
   nextstate TRG2CVG_C1
end

state TRG2CVG_C1
   startCamera -target "GroupMarker" -targetOffset (1, 0, 1) -anchored -fov .55 -duration 11 -noWait -useFootprint -useRadius -radiusTarget "Chieftain" 
   nextstate TRG2CVG_D
   wait -secs 6.667
end

#----------------------------
# Chieftain approves, and asks for more ideas
state TRG2CVG_D
   #playAnimation "Chieftain" (0x05516450) -noWait
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 8 -pitch -.01 -orient -fov .7 -heading 0.5 -snap -noWait
   nextstate TRG2CVG_D1
end

state TRG2CVG_D1
   nextstate TRG2CVG_E
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 11 -pitch -.01 -orient -fov .7 -heading 0.5 -noWait -duration 30
   wait -secs 6.667
end

#----------------------------
# Second guy suggests something awesome, followed by applause

state TRG2CVG_E
   startCamera -target "GroupMarker" -targetOffset (-.6, 0, 1) -offset 8 -pitch -.04 -fov .65 -orient -heading 0.5 -snap -noWait -useFootprint -useRadius -radiusTarget "Chieftain" 
   nextstate TRG2CVG_E1
end

state TRG2CVG_E1
   startCamera -target "GroupMarker" -targetOffset (-1, 0, 1) -anchored -fov .55 -duration 11 -noWait -useFootprint -useRadius -radiusTarget "Chieftain" 
   nextstate TRG2CVG_F
   wait -secs 7.333
end

#----------------------------
# Chieftain approves, and asks for more ideas
state TRG2CVG_F
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 11 -pitch -.01 -orient -fov .65 -heading 0.5 -snap -noWait
   #playAnimation "Chieftain" (0x0551664b) -noWait
   nextstate TRG2CVG_F1
end

state TRG2CVG_F1
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 14 -pitch -.01 -orient -fov .65 -heading 0.5 -duration 30 -noWait
   nextstate TRG2CVG_G
   wait -secs 7.25
end

#----------------------------
# Third guy suggests something random and weird, followed by confusions, isolated boos
state TRG2CVG_G
   startCamera -target "GroupMarker" -targetOffset (-2, 0, 1.5) -offset 8 -pitch -.04 -fov .65 -orient -heading 0.35 -snap -noWait -useFootprint -useRadius -radiusTarget "Chieftain" 
   nextstate TRG2CVG_G1
end

state TRG2CVG_G1
   startCamera -target "GroupMarker" -targetOffset (-1.5, 0, 1.5) -fov .55 -anchored -duration 1.5 -noWait -ease -useFootprint -useRadius -radiusTarget "Chieftain" 
   nextstate TRG2CVG_H
   wait -secs 4.5
end

#----------------------------
# Chieftain looks confused, but then moves on, leads crowd in chanting, cheers follow

state TRG2CVG_H
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 10 -pitch -.02 -orient -fov .65 -heading 0.5 -snap -noWait
   #playAnimation "Chieftain" (0x055169a4) -noWait      
   nextstate TRG2CVG_H1
   startsound music_trg_to_civ_end
end

state TRG2CVG_H1
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 13 -pitch -.02 -orient -fov .65 -heading 0.5 -duration 30 -noWait
   wait -secs 4.55
   nextstate TRG2CVG_H2
end

####

state TRG2CVG_H2
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 13 -pitch -.03 -orient -fov .65 -heading 0.5 -snap -noWait
   nextstate TRG2CVG_H3
end

state TRG2CVG_H3
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 16 -pitch -.03 -orient -fov .65 -heading 0.5 -noWait -duration 10
   nextstate TRG2CVG_H4
   wait -secs 2.85
end

####

state TRG2CVG_H4
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 16 -pitch -.04 -orient -fov .65 -heading 0.5 -snap -noWait
   nextstate TRG2CVG_H5
end

state TRG2CVG_H5
   startCamera -target "Chieftain" -targetOffset (0, 0, .75) -useRadius -offset 20 -pitch -.04 -orient -fov .65 -heading 0.5 -noWait -duration 10
   nextstate TRG2CVG_J
   wait -secs 2.95
end

#----------------------------
# fireworks and celebration, fade out

state TRG2CVG_J
   startEffect "fireworks" civ_party_fireworks_transition -target "TRGCityHallLocation" -noWait -offset (0, -5, 0) -attached
   startCamera -target "TRGCityHallLocation" -targetOffset (0, 0, .65) -useRadius -useFootprint -offset 10 -pitch -.06 -heading 0.5  -fov .75 -noWait -duration 13
   nextstate TRG2CVG_J1
   wait -secs 5
   mixevent ducksfx 0 
end

state TRG2CVG_J1
   startEffect "fireworks2" civ_party_fireworks_transition -target "TRGCityHallLocation" -noWait -offset (0, -2, 0) -attached
   nextstate TRG2CVG_J2 
   wait -secs 3
end

state TRG2CVG_J2
   startEffect "fadeOut" fade_to_black_1 -noWait 
   nextstate TRG2CVG_END   
   wait -secs 2
end

state TRG2CVG_END
   startEffect "black" black_screen -noWait
   mixevent ducksfx 0 
   setExitState TRG2CVG_END2
   nextstate TRG2CVG_END2
end

state TRG2CVG_END2
   setExitState null
   description "TRG2CVG_ShowCityHall_END"
end

#----------------------------------------------

state TRG2CVG_CivStart
   letterbox -on
   setExitState TRG2CVG_CivStart_cleanup
   startEffect "shake" civ_entry_shake -noWait
   startEffect "fade" fade_from_black_quick -noWait
   startEffect "dustshake" civ_earthquake_dust -target "CityHallBeingBuilt" -noWait
   startCamera -target "CityHallBeingBuilt" -targetOffset (0, 0, .4) -useRadius -useFootprint  -offset 3 -pitch 0 -heading 0.507 -orient -noWait -fov .8 -snap
   # Note on pauseGame below:  With the current design it's not absolutely necessary to pause the civ game during
   # this cinematic.  However as a rule we pause all cinematics in civ game.  pterry 12/06/2007
   # pauseGame
   nextState TRG2CVG_CivStart_b
end

state TRG2CVG_CivStart_b
   startVignette "" "Vignettes_Civ!open_vi.prop" (0, 0, 0) -relative object "PlayerCityPlaza" -face object "CityHallBeingBuilt" (0, 0, 0) -noWait
   startCamera -target "CityHallBeingBuilt" -targetOffset (0, 0, 0) -offset 120 -pitch 0.004 -heading 0.506 -orient -noWait -fov .75 -duration 6
   wait -secs 5.5
   nextState TRG2CVG_CivStart_d
end

state TRG2CVG_CivStart_d
   startCamera -target "CityHallBeingBuilt" -targetOffset (0, 0, 0) -offset 1000 -pitch -.15 -heading 0.506 -orient -ease -noWait -fov .75 -duration 7

   wait -secs 8
   nextState TRG2CVG_CivStart_TFrame1
end

state TRG2CVG_CivStart_TFrame1
   disableEscExit
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState TRG2CVG_CivStart_TFrame2
end

state TRG2CVG_CivStart_TFrame2
   disableEscExit
   text "xxx" cinematics_cvg!0x0000010D
   nextState TRG2CVG_CivStart_TFrame3
   wait -secs 1.0
end

state TRG2CVG_CivStart_TFrame3
   disableEscExit
   wait -forButton
   nextState TRG2CVG_CivStart_end
end

state TRG2CVG_CivStart_end
   disableEscExit
   unpauseGame
   letterbox -off
   text -hide   
   startCamera -target "CityHallBeingBuilt" -targetOffset (0, 0, 0) -offset 300 -pitch -.13 -heading 0.5 -orient -noWait -fov .75 -duration .5
   wait -secs .5
   nextState TRG2CVG_CivStart_cleanup
end

state TRG2CVG_CivStart_cleanup
   disableEscExit
   unpauseGame
   letterbox -off
   text -hide
   startCamera -target "CityHallBeingBuilt" -targetOffset (0, 0, 0) -offset 300 -pitch -.13 -heading 0.5 -orient -noWait -fov .75 -snap
end



