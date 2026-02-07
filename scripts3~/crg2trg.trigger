##################################
### CRG Transition To TRG Cinematic
##################################

state CRG2TRG
   # TODO disable this during authoring
   setExitState CRG_consequenceEnd
   description "CRG to TRG sequence"
   startEffect "fadeOut" fade_to_black_quick -noWait
   wait -secs 1
   nextState CRG2TRG_A
end

state CRG2TRG_A
   # TODO disable this during authoring
   startEffect "fadeIn" fade_from_black_quick -noWait
   addActor "TheAvatar" avatar -initialRelativePosition actorNest "AvatarNest" (0, -6, 0)    
   addActor "Buddy2" playerSpecies -initialRelativePosition actorNest "AvatarNest" (-3, 5, 0) 
   addActor "Buddy3" playerSpecies -initialRelativePosition actorNest "AvatarNest" (3, 5, 0)   
   letterbox -on
   startcamera -target "TheAvatar" -targetOffset (0, 0, 1) -pitch -.05 -heading .48 -offset 12 -duration 5 -fov .8 -follow -snap -orient -noWait -useFootprint -useRadius
   startEffect "stickPileA" cinematic_stick_pile -target "AvatarNest" -noWait -pinToSurface 
   clearAreaAroundObject "AvatarNest" 100.0 -objects -animals -snap
   nextState CRG2TRG_Establish
end
 
state CRG2TRG_Establish
   moveActor "Buddy2" (-4.2, 5, 0) -relative actorNest "AvatarNest" -face  actorNest "AvatarNest" -useFootprintRadius -snap
   moveActor "Buddy3" (4.2, 5, 0) -relative actorNest "AvatarNest" -face  actorNest "AvatarNest" -useFootprintRadius -snap
   startcamera -target "TheAvatar" -targetOffset (0, .2, 1)  -useFootprint -useRadius -pitch -.03 -heading .48 -offset 8 -duration 5 -fov .8 -follow -orient -snap -noWait
   startEffect "onGroundStick" cinematic_creature_stick_static -target "AvatarNest" -offset (0, -1, 0) -noWait -pinToSurface 
   moveActor "TheAvatar" (0, -.5, 0) -relative effect "onGroundStick" -face  effect "onGroundStick" -useFootprintRadius
   nextState CRG2TRG_ExamineStickA
end

#-----------------------------------------------------------------

state CRG2TRG_ExamineStickA
   nextState CRG2TRG_ExamineStickB
   #startsound music_crg_to_trg -escStop ##moved to animation 
   mixevent crg_to_trg 1
end

state CRG2TRG_ExamineStickB
   moveActor "TheAvatar" (0, 0, 0) -relative actor "TheAvatar" -face effect "onGroundStick" 
   nextState CRG2TRG_ExamineStickC  
   
end

state CRG2TRG_ExamineStickC
   playAnimation "TheAvatar" (0x04a4c879) -noWait -target effect "onGroundStick" -processAnimEventsUsingTarget

   wait -secs .2 

   nextState CRG2TRG_ExamineD
end

state CRG2TRG_ExamineD
   startcamera -target "onGroundStick" -targetOffset (0, -.1, 0) -duration 10 -fov .7 -anchored -noWait -sphere
   wait -secs 1 
   nextState CRG2TRG_ExamineE
end

state CRG2TRG_ExamineE
   startcamera -target "onGroundStick" -targetOffset (0, .15, 0) -duration 4 -fov .7 -anchored -noWait
   wait -secs 2 
   nextState CRG2TRG_ExamineF
end

state CRG2TRG_ExamineF
   startcamera -target "TheAvatar" -targetOffset (0, 0, 1)  -useFootprint -useRadius -pitch 0 -heading .5 -duration 15 -fov .75 -follow -noWait -anchored
   wait -secs 15 
   nextState CRG2TRG_ExamineG
end

state CRG2TRG_ExamineG
   startcamera -target "TheAvatar" -targetOffset (0, 0, 1)  -useFootprint -useRadius -pitch 0 -heading .5 -offset .5 -duration 200 -fov .75 -follow -noWait -anchored
   wait -secs 8.8 
   nextState CRG2TRG_ExamineH
end

state CRG2TRG_ExamineH
   startcamera -target "TheAvatar" -targetOffset (0, 0, 1.5)  -useFootprint -useRadius -pitch 0.035 -heading .6 -fov .75 -offset 4 -snap -follow -orient -noWait 
   nextState CRG2TRG_ExamineI
end

state CRG2TRG_ExamineI
   startcamera -target "TheAvatar" -targetOffset (0, 0, 1.66)  -useFootprint -useRadius -fov .7 -duration 5 -anchored
   wait -secs 5 
   nextState CRG2TRG_StickThrowA
end

#-----------------------------------------------------------------

state CRG2TRG_StickThrowA
   startcamera -target "TheAvatar" -targetOffset (0, .2, 1.25)  -useFootprint -useRadius -pitch 0 -heading .48 -offset 7 -fov .7 -follow -orient -snap -noWait
   nextState CRG2TRG_StickThrowB
end

state CRG2TRG_StickThrowB
   startcamera -target "TheAvatar" -targetOffset (0, .2, .8)  -useFootprint -useRadius -duration 5 -fov .7 -noWait -anchored
   wait -secs 3.5 
   nextState CRG2TRG_StickThrowC
end

state CRG2TRG_StickThrowC
   startcamera -target "TheAvatar" -targetOffset (0, .2, 2.5) -duration 1 -anchored -noWait
   stopEffect "onGroundStick"   
   wait -secs .5 
   nextState CRG2TRG_StickThrowD
end

state CRG2TRG_StickThrowD
   startEffect "stickThrow" crg2trg_stick_toss -target "TheAvatar" -offset (0, 0, 0) -noWait 
   startcamera -target "TheAvatar" -targetOffset (0, 0, 8) -pitch 0.01 -heading 0 -offset 5 -follow -duration 5 -fov .5 -snap -orient -noWait
   nextState CRG2TRG_StickThrowE
end

state CRG2TRG_StickThrowE
   startcamera -target "TheAvatar" -targetOffset (0, 0, 8) -pitch 0.13 -heading 0 -offset 5 -follow -duration 3 -fov .5 -orient -noWait
   wait -secs 4.15 
   stopEffect "stickPileA"
   nextState CRG2TRG_StickHitsA
end

#-----------------------------------------------------------------

state CRG2TRG_StickHitsA
   stopEffect "stickThrow" 
   startEffect "stickPileB" cinematic_stick_pile_anim -target "AvatarNest" -offset (0, 0, 0) -noWait      
   
   #startEffect "stickFall" crg2trg_stick_fall -target "TheAvatar" -offset (0, 0, 0) -noWait        
   startcamera -target "TheAvatar" -targetOffset (0, 0, 1)  -useFootprint -useRadius -pitch -.05 -heading .5 -offset 12 -follow -duration 7 -fov .7 -orient -noWait  -snap
   
   wait -secs 2.2 
   nextState CRG2TRG_StickHitsB
end

state CRG2TRG_StickHitsB  
   startcamera -target "AvatarNest" -targetOffset (0, 0, 1)  -useFootprint -useRadius -pitch 0 -anchored -follow -duration 1 -fov .7 -orient -noWait  
   wait -secs 3 
   nextState CRG2TRG_GrabsStickAgainA
end

#-----------------------------------------------------------------

state CRG2TRG_GrabsStickAgainA     
   moveActor "Buddy2" (-2, 2, 0) -relative actorNest "AvatarNest" -face  actorNest "AvatarNest" -useFootprintRadius -noWait
   moveActor "Buddy3" (2, 2, 0) -relative actorNest "AvatarNest" -face  actorNest "AvatarNest" -useFootprintRadius -noWait
   startcamera -target "AvatarNest" -follow -duration 14  -fov 1 -noWait -anchored
   wait -secs 1.5
   nextState CRG2TRG_NestFireA
end
   
#-----------------------------------------------------------------

state CRG2TRG_NestFireA
   moveActor "Buddy2" (0, 0, 0) -relative actor "Buddy2" -face actorNest "AvatarNest" -noWait
   moveActor "Buddy3" (0, 0, 0) -relative actor "Buddy3" -face actorNest "AvatarNest" -noWait
   playAnimation "Buddy2" (0x04a4c87f) -noWait -target object "AvatarNest"
   playAnimation "Buddy3" (0x04f7c6df)  -noWait -target object "AvatarNest"
   wait -secs 3 
   nextState CRG2TRG_NestFireB
end

state CRG2TRG_NestFireB
   startEffect "campfire" crg2trg_fire_campfire -target "AvatarNest" -noWait
   nextState CRG2TRG_ChieftainA
   wait -secs 9 
end

state CRG2TRG_ChieftainA
   #stopEffect "stickPileB"
   startcamera -target "TheAvatar" -targetOffset (0, 0, 1.5)  -useFootprint -useRadius -pitch -.05 -heading 0 -snap -offset 4 -fov 1 -orient -noWait 
   nextState CRG2TRG_ChieftainB        
end

state CRG2TRG_ChieftainB
   startcamera -target "TheAvatar" -targetOffset (0, 0, 1.5)  -useFootprint -useRadius -pitch -.05 -heading 0 -duration 10 -offset 10 -fov 1 -orient -noWait 
   wait -secs 6 
   # TODO disable this during authoring
   nextState TransitionToTRG        
end

#-----------------------------------------------------------------

state TransitionToTRG
   stopEffect "onGroundStick"
   stopEffect "heldStick"
   nextState CRG_consequenceEnd
end

state CRG_consequenceEnd
   stopEffect "fadeOut"
   stopEffect "fadeIn"
   sendMessage -id 0x04b719d4 -data1 0x01654c02 #kTribeMode - trigger model pre-loading 
   sendMessage -id 0x0477f66c #kCinematicMessageTransitionToTribe
    mixevent crg_to_trg 0
end
   
##################################
### Beginning of Tribe cinematic
##################################
state TRG_Begin
   startEffect "fadeInA" fade_from_black_1 -noWait
   setExitState TRG_FreezeFrame1_esc
   letterbox -on
   addActor "Chieftain" avatar
   moveActor "Chieftain" (-5, 2, 0) -relative object "TribeFire" -face object  "TribeHut" (0, 0, 0) -snap
   startCamera -target "TribeFire" -targetOffset (0, 0, .25) -offset 6 -pitch -.05 -orient -fov .75 -heading -.25 -snap -noWait
   nextState TRG_Begin2b
end

state TRG_Begin2b
   startVignette "Chieftain" "Vignettes_Tribe!trg_build.prop" (0, 0, 0) -relative object "TribeFire" -face object "TribeFire" (0, 2, 0) -noWait
   wait -secs 2.5
   startCamera -target "TribeFire" -targetOffset (0, 0, .5) -offset 8 -pitch -.05 -orient -fov .75 -heading -.25 -duration 3 -noWait
   nextState TRG_Begin2
end


state TRG_Begin2
   startsound music_cin_tribe_start
   wait -secs 2
    playAnimation "Chieftain" (0x05c82595) -noWait    
   startCamera -target "TribeHut" -targetOffset (0, 0, .15) -useRadius -useFootprint -anchored -ease -fov .75 -duration 2 -noWait
   nextState TRG_Begin3
end

state TRG_Begin3
   wait -secs 7.7
   startCamera -target "TribeHut" -targetOffset (0, 0, .15) -useRadius -useFootprint -anchored -offset -5 -ease -fov .7 -duration 7.7 -noWait
   nextState TRG_FreezeFrame1
end

#######

state TRG_FreezeFrame1_esc
   disableEscExit
   stopCamera
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState TRG_FreezeFrame2_esc
end

state TRG_FreezeFrame2_esc
   nextState TRG_FreezeFrame3_esc
   text "TRG_Accessorize" cinematics_trg!0x00000201
   wait -secs 1
end

state TRG_FreezeFrame3_esc
  wait -forButton
  nextState TRG_Revert_esc
end

state TRG_Revert_esc
   unpauseGame
   letterbox -off
   text -hide  
   startCamera -repositionBackToStart -snap
   wait -secs 1
end

#######

state TRG_FreezeFrame1
   disableEscExit
   stopCamera
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState TRG_FreezeFrame2
end

state TRG_FreezeFrame2
   nextState TRG_FreezeFrame3
   text "TRG_Accessorize" cinematics_trg!0x00000201
   wait -secs 1
end

state TRG_FreezeFrame3
  wait -forButton
  nextState TRG_Revert
end

state TRG_Revert  
   unpauseGame
   letterbox -off
   text -hide  
   startCamera -repositionBackToStart -duration 1
   wait -secs 1
end

#------------------------------------------------------------------------

state TRG_NameTribe
   text " "
   wait -forContinue
   sendMessage -id 0x0477dee6 #kCinematicMessageStartTribeInputModal
end
