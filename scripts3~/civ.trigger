state CVG_SendVehicleToCommodity
	description "CVG_SendVehicleToCommodity"
	letterbox -on
	startsound ui_tutorial_start
	mixevent civ_cin_start 1
	startCamera -offset 60  -pitch -.05 -target "PlayerVehicle" -noWait -duration .6
	pauseGame
	wait -secs 2
	preserveCinematicCamView
	nextstate CVG_SendVehicleToCommodity_2
end
state CVG_SendVehicleToCommodity_2
	description "CVG_SendVehicleToCommodity_2"
	letterbox -on
	pauseGame
	sendMessage -id 0x056cfe69  # kCinematicMessageSendVehicleToCommodityPart2
	startCamera -offset 100 -pitch -.05 -target "SpiceCommodityNode" -ballistic -noWait -duration 3 
	wait -secs 5
	nextState CVG_SendVehicleToCommodity_3
end

state CVG_SendVehicleToCommodity_3
	pauseGame -screenEffect -pauseGraphics
	wait -secs .135
	nextState CVG_SendVehicleToCommodity_4
end

state CVG_SendVehicleToCommodity_4
	nextState CVG_SendVehicleToCommodity_5
	text "CVG_SendVehicleToCommodity_2" cinematics_cvg!0x00000213
	wait -secs 1
end

state CVG_SendVehicleToCommodity_5
  wait -forButton
  nextState CVG_SendVehicleToCommodity_6
end

state CVG_SendVehicleToCommodity_6
	disableEscExit
	unpauseGame
	letterbox -off
	text -hide
	wait -secs 1
	startCamera -repositionBackToStart -duration 1 
end   


state CVG_Test
	startCamera -offset 120 -pitch -.1 -target "CityHallForFirstHarvesterReturn" -noWait -follow -orient -heading 0.5 -sphere -snap
	#startEffect "debug" cpTest  -target "CityHallForFirstHarvesterReturn" -offset (0, 0, 0) 
	text "CVG_HArvesterReturns" cinematics_cvg!0x00000100
	pauseGame
	wait -forButton
end


state CVG_PRE_NewCityAppears
	pauseGame
   disableEscExit
	nextstate CVG_NewCityAppears
	startEffect "fadeOutA" fade_to_black_quick -noWait
	wait -secs 1   
end

state CVG_NewCityAppears 
   enableEscExit
   sendMessage -id 0x05668f43  # kCinematicMessageNewCityAppears  
	startsound tribe_tocity_sting
	letterbox -on
	startEffect "fadeInA" fade_from_black_quick -noWait  
	startCamera -offset 80 -pitch -.1 -target "NewCityLocation" -snap -noWait -orient -heading 0
   wait -forContinue
	nextState CVG_NewCityAppearsB
end

state CVG_NewCityAppearsB
	startCamera -offset 200 -pitch -.1 -target "actualNewCityLocation" -duration 10 -noWait -orient -heading .5
	pauseGame
	wait -secs 10
	nextState CVG_NewCityAppears2
end

state CVG_NewCityAppears2
	pauseGame -screenEffect -pauseGraphics
	wait -secs .135
	nextState CVG_NewCityAppears3
end

state CVG_NewCityAppears3
	nextState CVG_NewCityAppears4
	text "CVG_NewCityAppears" cinematics_cvg!0x00000400
	wait -secs 1
end

state CVG_NewCityAppears4
  wait -forButton
end

state CVG_PlayerCityAttacked
	description "CVG_PlayerCityAttacked"
	startsound ui_tutorial_start
	letterbox -on
	text "CVG_PlayerCityAttacked" cinematics_cvg!0x00000700
	startCamera -offset 150 -pitch -.1 -target "AttackedCityHall" -snap -noWait -orient -heading 0.5 -sphere
	pauseGame
	wait -forButton
	setExitState null
end


state CVG_UnlockSea
	description "CVG_UnlockSea"
	letterbox -on
	startsound ui_tutorial_start
	mixevent civ_cin_start 1
	text "CVG_UnlockSea" cinematics_cvg!0x00000601
	startCamera -offset 150 -pitch -.1 -target "CityHall" -snap -noWait -orient -heading 0.5 -sphere
	pauseGame
	nextState CVG_UnlockSea_2
	setExitState CVG_UnlockSea_2
	wait -forButton
end
state CVG_UnlockSea_2
	text "CVG_UnlockSea_2" cinematics_cvg!0x00000602
	wait -forButton
	setExitState null
end

state CVG_UnlockAir
	description "CVG_UnlockAir"
	letterbox -on
	startsound ui_tutorial_start
	mixevent civ_cin_start 1
	text "CVG_UnlockAir" cinematics_cvg!0x00000603
	startCamera -offset 150 -pitch -.1 -target "CityHall" -snap -noWait -orient -heading 0.5 -sphere
	pauseGame
	nextState CVG_UnlockAir_2
	setExitState CVG_UnlockAir_2
	wait -forButton
end
state CVG_UnlockAir_2
	text "CVG_UnlockAir_2" cinematics_cvg!0x00000604
	wait -forButton
	setExitState null
end

#############################################################

state CVG_Capture
	startEffect "fadeOutA" fade_to_black_quick -noWait
	wait -secs 1
	pauseGame
   setExitState CVG_capture_esc_A
	nextState CVG_CaptureA
end

state CVG_CaptureA
	letterbox -on
	startsound ui_tutorial_start
	startEffect "fadeInA" fade_from_black_quick -noWait
	startCamera -offset 14 -targetOffset (0, 0, 0) -useRadius  -fov .75 -pitch -.1 -target "CityHall" -snap -noWait -orient -heading 0.5
   setExitState CVG_capture_esc_A
	nextState CVG_CaptureA2 
end

state CVG_CaptureA2
	startCamera -offset 12 -targetOffset (0, 0, 0) -useRadius  -fov .75 -pitch -.1 -target "CityHall" -duration 10 -noWait -orient -heading 0.5
   wait -secs 3   
   setExitState CVG_capture_esc_A
	nextState CVG_CaptureA3   
end

state CVG_CaptureA3
    sendMessage -id 0x05dfb3c8  # kCinematicMessageCityChangeTriggerVignette
    sendMessage -id 0x05dfb77f  # kCinematicMessageCityChangeSwapBuildings
    sendMessage -id 0x05dfb782  # kCinematicMessageCityChangeChangeWallColor
    sendMessage -id 0x05dfb786  # kCinematicMessageCityChangeCitizenColor
    sendMessage -id 0x05dfb789  # kCinematicMessageCityChangeFlagColor
	startCamera -offset 7 -targetOffset (0, 0, 0) -useRadius  -pitch -.1 -target "CityPlaza" -duration 2 -noWait -orient -heading 0.5 -ease
   wait -secs 2
   setExitState CVG_capture_esc_A
	nextState CVG_CaptureA4   
end

state CVG_CaptureA4
   sendMessage -id 0x05dbc31e  # kCinematicMessageCityChangeCivilization
	startCamera -offset 6 -targetOffset (0, 0, 0) -useRadius  -pitch -.1 -target "CityPlaza" -duration 15 -noWait -orient -heading 0.5 -ease
	wait -secs 15
   setExitState null
	nextState CVG_CaptureB   
end

state CVG_CaptureB
	pauseGame -screenEffect -pauseGraphics
	wait -secs .135
	nextState CVG_CaptureC
end

state CVG_CaptureC
	textFromCode "CaptureString"
	wait -secs 1
	nextState CVG_CaptureD
end

state CVG_CaptureD
	wait -forButton
end
 
########

state CVG_capture_esc_A
   sendMessage -id 0x05dbc31e  # kCinematicMessageCityChangeCivilization
end

# TODO here, may need more escape states depending on how events are staggered, with each
# escape state calling subsequent escape states

#############################################################


state CVG_Lose
	description "CVG_Lose"
	letterbox -on
	text "CVG_Lose" cinematics_cvg!0x00000108
	startCamera -offset 150 -pitch -.1 -target "CityHall" -snap -noWait -sphere
	pauseGame
	wait -forButton
end

#############################################################
# Tier 3 Superweapons
#############################################################

state CVG_RelT3
	letterbox -on
	startCamera -offset 200 -pitch -.1 -target "CityHall" -snap -noWait -sphere
	wait -secs 4
	nextState CVG_RelT3a
end	

state CVG_RelT3a
	startCamera -offset 1000 -target "CityHall" -duration 2
	wait -secs 3
	nextState CVG_RelT3b
end

state CVG_RelT3b
	startCamera -offset 1000 -target "OppositeSide" -duration 5 -sphere
	wait -secs 18
end

state CVG_MilT3
	letterbox -on
	startCamera -offset 200 -pitch -.1 -target "CityHall" -snap -noWait -sphere
	wait -secs 4
	nextState CVG_MilT3a
end	

state CVG_MilT3a
	startCamera -offset 1000 -target "CityHall" -duration 2
	wait -secs 3
	nextState CVG_MilT3b
end

state CVG_MilT3b
	startCamera -offset 1000 -target "OppositeSide" -duration 5 -sphere
	wait -secs 18
end

state CVG_EcoT3
	letterbox -on
	startCamera -offset 600 -pitch -.1 -target "CityHall" -snap -noWait -sphere
	wait -secs 6
end	

