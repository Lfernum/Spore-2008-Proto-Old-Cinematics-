state CLG_letterbox
   letterbox -on
   wait -secs 500
end

state CLG_StartCRG
   sendMessage -id 0x047c1d19
end

########################
state orientTest
   addActor "TheAvatar" avatar 
   playAnimation "TheAvatar" (0x053d9bc9) 
   #moveActor "TheAvatar" (0, 3, 0) -relative actor "TheAvatar" -face object "AvatarNest"
   startEffect "blah" cpTest -target "TheAvatar" -offset (0, 0, 0) -noWait -attached
   wait -secs 10
   letterbox -on
end

state CLG2CRG
   setExitState setupCreature
   preserveCinematicCamView
   letterbox -on
   addActor "TheAvatar" avatar -initialRelativePosition nearestWater "AvatarNest" (0, -12, 0) 

   # just move them somewhere, out of the shot
   addActor "Buddy1" playerSpecies -highLOD -initialRelativePosition nearestWater "AvatarNest" (0, -20, 0)
   addActor "Buddy2" playerSpecies -highLOD -initialRelativePosition nearestWater "AvatarNest" (-3, -25, 0)
   addActor "Buddy3" playerSpecies -highLOD -initialRelativePosition nearestWater "AvatarNest" (-6, -30, 0) 
   addActor "Buddy4" playerSpecies -highLOD -initialRelativePosition nearestWater "AvatarNest" (3, -35, 0) 
   addActor "Buddy5" playerSpecies -highLOD -initialRelativePosition nearestWater "AvatarNest" (6, -40, 0)

   
   addActor "npc1" npc -archetype "NPC_Small_Social" -initialRelativePosition nearestWater "AvatarNest" (12, 4, 0)
   addActor "npc2" npc -archetype "NPC_Small_Social" -initialRelativePosition nearestWater "AvatarNest" (13, 3, 0)
   addActor "npc3" npc -archetype "NPC_Small_Social" -initialRelativePosition nearestWater "AvatarNest" (12, 4, 0) 
   addActor "npc4" npc -archetype "NPC_Small_Social" -initialRelativePosition nearestWater "AvatarNest" (14, 5, 0) 
   addActor "npc5" npc -archetype "NPC_Small_Social" -initialRelativePosition nearestWater "AvatarNest" (14, 2.5, 0)
   
   startEffect "fadeFromBlack" fade_from_black_1 -noWait
   startEffect "camera_splash" camera_splash -noWait

   mixevent cell_trans_fade 0  
   mixevent cell_trans_end 1
   mixevent cell_to_crg_beach_music 1
   mixevent crg_epic_pause 1

   moveActor "TheAvatar" (0, 0, 0) -relative actor "TheAvatar" -face object "AvatarNest" -noWait -snap
   startcamera -target "TheAvatar" -targetOffset (0, 0, -.5) -pitch -.07 -heading .5 -offset 8 -follow -orient -fov .45 -snap
   nextState CLG2CRG_A
   wait -secs 0.5
end

state CLG2CRG_A
   moveActor "npc1" (0, 0, -2) -relative actor "npc1" -face actor "TheAvatar" -noWait -snap
   moveActor "npc2" (0, 0, -2) -relative actor "npc2" -face actor "npc1" -noWait -snap
   moveActor "npc3" (0, 0, -2) -relative actor "npc3" -face actor "npc2" -noWait -snap
   moveActor "npc4" (0, 0, -2) -relative actor "npc4" -face actor "npc2" -noWait -snap
   moveActor "npc5" (0, 0, -2) -relative actor "npc5" -face actor "npc1" -noWait -snap
   startsound c2crg_vo_appear
   
   moveActor "TheAvatar" (0, 0, 0) -relative actor "TheAvatar" -face object "AvatarNest" -noWait -snap
   startcamera -target "TheAvatar" -targetOffset (0, 0, .5) -useRadius -pitch -.07 -heading .5 -anchored -duration 2 -noWait -orient -fov .45 -ease
   nextState CLG2CRG_B
   wait -secs 0.5
end

state CLG2CRG_B
   playAnimation "TheAvatar" (0x053d9bc9) -noWait
   moveActor "TheAvatar" (0, 0, 0) -relative actor "TheAvatar" -face object "AvatarNest"
   nextState CLG2CRG_C
   wait -secs 1
end

state CLG2CRG_C
   startcamera -target "TheAvatar" -targetOffset (0, 0, .5) -useRadius -pitch 0 -heading .5 -anchored -offset 1 -duration 5 -noWait -orient -fov .4 -ease
   nextState CLG2CRG_D
   #playAnimation "TheAvatar" (0x04767ed9) 
   wait -secs 7
end

##########################################
# POV shot--vision is blurry and blinks
state CLG2CRG_D
   starteffect "blink" camera_blink -noWait
   starteffect "povshake" clg2crg_povshake -noWait
   startcamera -target "TheAvatar" -targetOffset (0, 3, 2) -useRadius -pitch 0 -heading 0 -offset 1 -noWait -orient -fov .75 -snap
   mixevent cell_crg_lowpass 1
   startsound c2crg_vo_lookaround

   playAnimation "npc1" (0x051870fa) -noWait
   playAnimation "npc2" (0x0519e1ac) -noWait
   playAnimation "npc3" (0x0519e1be) -noWait
   playAnimation "npc4" (0x05418e2d) -noWait
   playAnimation "npc5" (0x05418e4f) -noWait
   
   nextState CLG2CRG_D1   
end

state CLG2CRG_D1
   startcamera -target "npc1" -useRadius -anchored -duration .75 -noWait -orient -fov .75 
   nextState CLG2CRG_D2   
   wait -secs 4
end

state CLG2CRG_D2
   startcamera -target "TheAvatar" -targetOffset (-2, 5, 2) -useRadius -anchored -duration .5 -noWait -orient -fov .75 -ease
   nextState CLG2CRG_D3
   wait -secs 2 
end

state CLG2CRG_D3
   startcamera -target "TheAvatar" -targetOffset (0, 5, 2) -useRadius -anchored -duration .6 -noWait -orient -fov .75 -ease
   nextState CLG2CRG_E  
   wait -secs 1
end

##########################################
# Avatar calls his friends and they head off to shore
state CLG2CRG_E
   mixevent cell_crg_lowpass 0
   moveActor "TheAvatar" (0, 0, 0) -relative actor "TheAvatar" -face object "AvatarNest"
   nextState CLG2CRG_E1
   startsound c2crg_vo_callbuddy
end

state CLG2CRG_E1
   startcamera -target "TheAvatar" -targetOffset (0, 0, .25) -useRadius -pitch -.05 -heading -.1 -offset 10 -follow -orient -fov .75 -snap
   wait -secs .2
   nextState CLG2CRG_E2
end

state CLG2CRG_E2
   #startcamera -target "TheAvatar" -targetOffset (0, 0, .25) -useRadius -anchored -fov .75 -noWait -snap
   #moveActor "TheAvatar" (0, 0, 0) -relative actor "TheAvatar" -face actor "Buddy1" 
   wait -secs 1
    nextState CLG2CRG_E3
end

state CLG2CRG_E3
   #startcamera -target "TheAvatar" -targetOffset (0, 4, .25) -useRadius -anchored -fov .75 -duration 6 -noWait
   #playAnimation "TheAvatar" (0x04767f02) -noWait
   startEffect "cell_call" cell_call -target "TheAvatar" -noWait   
    moveActor "Buddy1" (-2, -8, 0) -relative actor "TheAvatar" -face actor "TheAvatar" -noWait -snap
    moveActor "Buddy2" (-3, -8, 0) -relative actor "TheAvatar" -face actor "TheAvatar" -noWait -snap
    moveActor "Buddy3" (-6, -8, 0) -relative actor "TheAvatar" -face actor "TheAvatar" -noWait -snap
    moveActor "Buddy4" (3, -8, 0)  -relative actor "TheAvatar" -face actor "TheAvatar" -noWait -snap
    
    moveActor "Buddy5" (0, -8, 0) -relative actor "TheAvatar" -face actor "TheAvatar" -noWait -snap
    startsound c2crg_vo_buddies
    nextState CLG2CRG_E4    
    wait -secs 2
end

state CLG2CRG_E4
   #startcamera -target "TheAvatar" -targetOffset (0, 0, .25) -useRadius -anchored -fov .75 -duration 6 -noWait
   #TODO play avatar looking around animation here (looking at buddies pass by)
    moveActor "Buddy1" (0, 2, 0) -relative  object "AvatarNest" -face object "AvatarNest" -noWait 
    moveActor "Buddy2" (-3, 2, 0) -relative  object "AvatarNest" -face object "AvatarNest" -noWait 
    moveActor "Buddy3" (-6, 2, 0) -relative  object "AvatarNest" -face object "AvatarNest" -noWait 
    moveActor "Buddy4" (3, 2, 0)  -relative  object "AvatarNest" -face object "AvatarNest" -noWait 
    nextState CLG2CRG_E5
    wait -secs 4
end

state CLG2CRG_EX
   #TODO close shot on avatar as dudes swim by
   startcamera -target "TheAvatar" -targetOffset (0, 0, .25) -useRadius -anchored -fov .75 -duration 6 -noWait
    wait -secs 3
end

state CLG2CRG_E5
   moveActor "Buddy5" (0, 0, 0) -relative actor "Buddy5" -face object "AvatarNest" -noWait -snap
   moveActor "TheAvatar" (0, 0, 0)  -relative  object "AvatarNest" -face object "AvatarNest" -noWait    
   #TODO change this to follow the avatar
   startcamera -target "TheAvatar" -targetOffset (0, 0, .25) -useRadius -offset 10 -fov .75 -follow -duration 6 -noWait
   #moveActor "TheAvatar" (0, 0, 0)  -relative  object "AvatarNest" -face object "AvatarNest" -noWait 
   nextState CLG2CRG_F
   wait -secs 4
end

##########################################
# One straggler remains....

state CLG2CRG_F
   moveActor "monster" (0, 0, 0) -relative actor "Buddy5" -face object "AvatarNest" -noWait -snap
   playAnimation "monster" (0x05419b51) -noWait
   playAnimation "Buddy5" (0x053ecfa2) -noWait   
   #moveActor "Buddy5" (0, 0, 0)  -relative object "AvatarNest" -face object "AvatarNest" -noWait
   startcamera -target "Buddy5" -targetOffset (0, 0, 1) -useRadius -sphere -fov .5 -follow -anchored -duration 2 -noWait -ease
   wait -secs 4
   nextState CLG2CRG_F1
   startsound c2crg_vo_bait
   mixevent predator_moment 1
end

state CLG2CRG_F1
   startcamera -target "Buddy5" -targetOffset (0, 0, 1) -fov .6 -anchored -duration 6 -ease
   moveActor "monster" (0, 0, 0) -relative actor "Buddy5" -face object "Buddy5" -noWait -snap
  
   moveActor "TheAvatar" (0, 0, 0) 0 -relative object "AvatarNest" -face actor "Buddy5" -snap
   moveActor "Buddy1" (0, 1, 0) 0 -relative object "AvatarNest" -face actor "Buddy5" -snap
   moveActor "Buddy2" (1, 0, 0) 0  -relative object "AvatarNest" -face actor "Buddy5" -snap
   moveActor "Buddy3" (0, -1, 0) 0 -relative object "AvatarNest" -face actor "Buddy5" -snap
   moveActor "Buddy4" (-1, 0, 0) 0 -relative object "AvatarNest" -face actor "Buddy5" -snap  
   startsound c2crg_bigfish_attack
   nextState CLG2CRG_G
   wait -secs 7
end

##########################################
# Anyway, let's see where the other folk have ended up
state CLG2CRG_G
   moveActor "monster" (0, -100, 0) -relative actor "Buddy5" -noWait -snap
   startcamera -target TheAvatar -pitch -.05 -heading .4 -offset 13 -noWait -follow -orient -fov .55 -snap
   playAnimation "TheAvatar" (0x053ecfe8) 
   playAnimation "Buddy1" (0x0540421c) -noWait
   playAnimation "Buddy2" (0x05404221) -noWait  
   playAnimation "Buddy3" (0x0577c60a) -noWait
   playAnimation "Buddy4" (0x0577c60d) -noWait
   nextState creaturegoals1   
   startsound c2crg_vo_scared
end

state creaturegoals1
   letterbox -on
   moveActor "TheAvatar" (0, 0, 0) 0 -relative object "AvatarNest" -face actor "Buddy5" -snap
   moveActor "Buddy1" (0, 1, 0) 0 -relative object "AvatarNest" -face actor "Buddy5" -snap
   moveActor "Buddy2" (1, 0, 0) 0  -relative object "AvatarNest" -face actor "Buddy5" -snap
   moveActor "Buddy3" (0, -1, 0) 0 -relative object "AvatarNest" -face actor "Buddy5" -snap
   moveActor "Buddy4" (-1, 0, 0) 0 -relative object "AvatarNest" -face actor "Buddy5" -snap  
   
   nextState creaturegoals1b
   startcamera -target TheAvatar -targetOffset (0, 0, .3) -pitch -.05 -heading .5 -offset 10 -noWait -follow -orient -fov .65 -snap
end

state creaturegoals1b
   moveActor "TheAvatar" (0, 0, 0) 0 -relative object "AvatarNest" -face actor "TheAvatar" 
   moveActor "Buddy1" (0, 1, 0) 0 -relative object "AvatarNest" -face actor "TheAvatar" 
   moveActor "Buddy2" (1, 0, 0) 0  -relative object "AvatarNest" -face actor "TheAvatar" 
   moveActor "Buddy3" (0, -1, 0) 0 -relative object "AvatarNest" -face actor "TheAvatar" 
   moveActor "Buddy4" (-1, 0, 0) 0 -relative object "AvatarNest" -face actor "TheAvatar" 
   
   description "creaturegoals1"
   playAnimation "TheAvatar" (0x0519cbc2) -noWait
   playAnimation "Buddy1" (0x051870fa) -noWait
   playAnimation "Buddy2" (0x051870f2) -noWait  
   playAnimation "Buddy3" (0x05418e4f) -noWait
   playAnimation "Buddy4" (0x05418e2d) -noWait      
   
   text "crggoals3" cinematics_crg!0x04864c1f
    startcamera -target TheAvatar -targetOffset (0, 0, .3) -anchored -offset -15 -noWait -duration 250 -fov .65 
   wait -secs 4
   nextstate creaturegoals2
end

state creaturegoals2
   description "creaturegoals2"
   letterbox -on
   text "crggoals3" cinematics_crg!0x04864c2f
   wait -secs 4
   nextstate creaturegoals3
end

state creaturegoals3
   disableEscExit
   #playAnimation "Buddy3" (0x0519cbc2) -noWait
   #playAnimation "Buddy2" (0x051870fa) -noWait
   #playAnimation "TheAvatar" (0x051870f2) -noWait  
   #playAnimation "Buddy4" (0x05418e4f) -noWait
   #playAnimation "Buddy1" (0x05418e2d) -noWait    
   pauseGame -screenEffect -pauseGraphics
   description "creaturegoals3"
   letterbox -on
   text "crggoals3" cinematics_crg!0x04864c3c
   wait -forButton
   nextState setupCreature
end

state setupCreature
   disableEscExit
   stopEffect "fadeFromWhite" 
   moveActor "TheAvatar" (0, 0, 0)  -relative object "AvatarNest" -snap -noWait
   moveActor "Buddy1" (1, -1, 0)  -relative object "AvatarNest" -face object "AvatarNest" -noWait -snap
   moveActor "Buddy2" (-1, -2, 0)  -relative object "AvatarNest" -face object "AvatarNest" -noWait -snap
   moveActor "Buddy3" (0, -1, 0)  -relative object "AvatarNest" -face object "AvatarNest" -noWait -snap
   moveActor "Buddy4" (2, -3, 0)  -relative object "AvatarNest" -face object "AvatarNest" -noWait  -snap      
   startCamera -offset 10 -pitch -.05 -heading .5 -target "TheAvatar" -fov .65 -orient -snap  
   #sendMessage -id 0x0476a4d1 #kCinematicMessageStartInputModal
   #wait -forContinue
   mixevent no_ears_toggle 1
   mixevent crg_epic_pause 0
   mixevent cell_to_crg_beach_music 0
   mixevent cell_crg_lowpass 0
   end