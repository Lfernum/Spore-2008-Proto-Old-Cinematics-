#-------------------------------------------------
#  Pre-editor

state CVG_UnlockUFO
   setExitState CVG_UnlockUFO_enterEditor_esc
   nextstate CVG_UnlockUFO_3
   startEffect "fadeOutA" fade_to_black_quick -noWait
   wait -secs 1
end

state CVG_UnlockUFO_3
   letterbox -on
   startEffect "fadeInA" fade_from_black_quick -noWait
   startVignette "" "Vignettes_Civ!c2s_vignette_part1.prop" (0, 0, 0) -relative object "PlayerCityPlaza" -face object "PlayerCityPlaza" (0, -10, 0) -noWait
   startCamera -offset 150 -pitch -.05 -target "CityHall" -snap -noWait -orient -heading 0.5 -sphere -fov .75
   wait -secs 3
   startsound music_sfx_civ_to_space_a -escstop
   mixevent c2t_duck 1
   nextstate CVG_UnlockUFO_4
end

state CVG_UnlockUFO_4
   startEffect "silo" vignette_ufo_silo_unpack -target "PlayerCityPlaza" -attached -noWait
   startCamera -target "silo" -targetOffset (0, 0, 10) -anchored -offset 25 -orient -duration .5 -ease -fov .6 -noWait   
   wait -secs 3
   nextstate CVG_UnlockUFO_5
end

state CVG_UnlockUFO_5
   startCamera -target "silo" -targetOffset (-6, 6, 2) -offset 30 -pitch -.025 -orient -heading .38 -snap -ease -fov .75 -noWait   
   nextstate CVG_UnlockUFO_6
end

state CVG_UnlockUFO_6
   startCamera -target "silo" -targetOffset (0, 0, 2) -anchored -duration 2 -ease -fov .7 -noWait   
   wait -secs 4
   nextstate CVG_UnlockUFO_7
end

state CVG_UnlockUFO_7
   startCamera -target "silo" -targetOffset (0, 0, 10) -offset 80 -pitch -.025 -orient -heading .38 -duration 1 -ease -fov .75 -noWait   
   wait -secs 4
   nextstate CVG_UnlockUFO_enterEditor
end

####

state CVG_UnlockUFO_enterEditor
   disableEscExit
   startCamera -target "PlayerCityPlaza" -targetOffset (0, 0, 1) -offset 40 -pitch -.025 -orient -heading .38 -duration 3 -ease -fov .75 -noWait  
   startEffect "fadeOut" fade_to_black_1 -noWait 
   wait -secs 3
   mixevent c2t_duck 0
end

state CVG_UnlockUFO_enterEditor_esc
   disableEscExit
   startEffect "fadeOut" fade_to_black_1 -noWait 
   wait -secs 3
   mixevent c2t_duck 0
end


#-------------------------------------------------
#  Post-editor

state CVG2SPG
   setExitState CVG2SPG_cleanup
   letterbox -on
   nextstate CVG2SPG_B
   startsound music_sfx_civ_to_space_b -escstop
   mixevent c2t_duck 1
end

state CVG2SPG_B
   startVignette "" "Vignettes_Civ!c2s_vignette_part2.prop" (0, 0, 0) -relative object "PlayerCityPlaza" -face object "PlayerCityPlaza" (0, -10, 0) -noWait
   startEffect "silo" vignette_ufo_silo_pack -target "PlayerCityPlaza" -attached -noWait
   startCamera -target "silo" -targetOffset (0, 0, 1) -offset 10 -pitch -.025 -orient -heading .38 -snap -fov .75 -noWait   
   startEffect "fadeIn" fade_from_black_1 -noWait
   nextstate CVG2SPG_C
end

state CVG2SPG_C
   startCamera -target "silo" -targetOffset (0, 0, 10) -offset 80 -pitch -.025 -orient -heading .38 -duration 3 -fov .75 -noWait   
   wait -secs 9
   nextstate CVG2SPG_F
end

state CVG2SPG_F
   startCamera -target "silo" -targetOffset (0, 0, 4) -anchored -duration 3 -ease -fov .75 -noWait   
   wait -secs 5
   nextstate CVG2SPG_end
end

state CVG2SPG_end
   disableEscExit
   addActor "UFO" ufo
   sendMessage -id 0x0590cd26  # kMessageShowUFOForTransition
   startEffect "fireworks" civ_party_fireworks_transition -target "PlayerCityPlaza" -noWait -offset (0, 20, 0) -attached -persist
   startCamera -target "ufo" -duration 1 -offset 70 -follow 
   nextstate CVG2SPG_endB
   wait -secs 1
end

state CVG2SPG_endB
   startCamera -target "ufo" -duration 6 -offset 100 -pitch -.05 -heading 0 -follow -orient -noWait
   nextstate CVG2SPG_endC
   wait -secs 6
end

state CVG2SPG_endC
   startCamera -target "ufo" -duration 1 -offset 125 -pitch -.025 -heading 0 -follow -orient -noWait
   wait -secs 1
   nextState CVG2SPG_freezeFrame
end

####

state CVG2SPG_cleanup
   disableEscExit
   addActor "UFO" ufo
   sendMessage -id 0x0590cd26  # kMessageShowUFOForTransition
   stopEffect "silo"
   startEffect "fireworks" civ_party_fireworks_transition -target "PlayerCityPlaza" -noWait -offset (0, 20, 0) -attached -persist
   startCamera -target "ufo" -snap -offset 125 -follow -noWait
   wait -secs 1
   mixevent c2t_duck 0
   nextState CVG2SPG_cleanup2
end

state CVG2SPG_cleanup2
   disableEscExit
   startCamera -target "ufo" -snap -offset 125 -pitch -.025 -heading 0 -follow -orient -noWait
   nextState CVG2SPG_freezeFrame
end

####

state CVG2SPG_freezeFrame
   disableEscExit
   pauseGame -screenEffect -pauseGraphics
   stopCamera
   wait -secs .135
   nextState CVG2SPG_freezeFrame2  
end

state CVG2SPG_freezeFrame2
   disableEscExit
   text "" cinematics_spg!0x00000001
   wait -secs 1
   nextState CVG2SPG_freezeFrame3
end

state CVG2SPG_freezeFrame3
   disableEscExit
   wait -forButton
   mixevent c2t_duck 0
end