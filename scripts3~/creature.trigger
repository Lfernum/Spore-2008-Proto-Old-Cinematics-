######################################################################
# General Moments

state CRG_MomentButton
  wait -forButton
   nextState CRG_MomentCameraRevert
end

state CRG_MomentCameraRevert
   disableEscExit
   unpauseGame
   letterbox -off
   text -hide
   startCamera -repositionBackToStart -duration .35
end   

state CRG_SnapMomentButton
  wait -forButton
   nextState CRG_SnapMomentCameraRevert
end

state CRG_SnapMomentCameraRevert
   disableEscExit
   unpauseGame
   letterbox -off
   text -hide
   startCamera -repositionBackToStart -snap
end   

# ClickTheEgg 
state CRG_ClickTheEgg
   description "Evolve your creature"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "Congratulations! Despite a generally hostile work environment, and a boss who can be a real jerk sometimes, you've been promoted. Click the egg to lay down the genetic template for future generations to follow." cinematics_crg!0x04599f0d
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -forButton
   nextState CRG_MomentCameraRevert
end

#--------------------------------
# FirstDNA 
state CRG_FirstDNA
   description "Earning DNA Points"
   letterbox -on
   mixevent crg_cin_start 1
   addActor "TheAvatar" avatar
   startCamera -offset 8 -useRadius -useFootprint -target "TheAvatar" -targetOffset (0, 0, 1.5) -pitch 0 -snap -noWait
   wait -secs 2.68
   nextState CRG_FirstDNA2
end

state CRG_FirstDNA2
  pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState CRG_FirstDNA3
end

state CRG_FirstDNA3
   wait -secs 1
   text "DNA. It's all over the place. You'll want to collect as much DNA as you can. Earn DNA points with any of the three F's - food, fighting, and... friends. " cinematics_crg!0x04599f0e
   nextState CRG_MomentButton
end

#--------------------------------
# FirstPartUnlock 
state CRG_FirstPartUnlock
   letterbox -on
   mixevent crg_cin_start 1
   addActor "TheAvatar" avatar
   startCamera -offset 8 -target "TheAvatar" -targetOffset (0, 0, 1.5) -pitch 0 -snap -noWait
   wait -secs 1.5
   nextState CRG_FirstPartUnlock2
end

state CRG_FirstPartUnlock2
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState CRG_FirstPartUnlock2b
end

state CRG_FirstPartUnlock2b
   text "When a new part is discovered through combat or socialization, it opens a potential evolutionary path for future generations to follow. You can use newly opened parts the next time you visit the Creature Editor" cinematics_crg!0x04599f0f
   wait -secs 1
   nextState CRG_MomentButton
end

#--------------------------------

# FirstPosse 
state CRG_FirstPosse
   description "Posse"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "Evolution is a task best suited to pairs, but additional company never hurts. Creatures who join your posse will follow you and help out. Why? That's just how your posse rolls." cinematics_crg!0x04599f10
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -forButton
   nextState CRG_MomentCameraRevert
end

# SocialFailure 
state CRG_SocialFailure
   description "Social Failure"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "Social Failure" cinematics_crg!0x93e071dc
   wait -forButton
   nextState CRG_MomentCameraRevert
end

#-----------------------------------
# TargetedCreature
state CRG_TargetedCreature
   letterbox -on
   addActor "targetNPC" targetNPC
   mixevent crg_cin_start 1
   startCamera -offset 5 -targetOffset (0, 0, .5) -useRadius -useFootprint -target "targetNPC" -noWait -duration .6
   playAnimation "targetNPC" (0x05c05d22) 
   wait -secs 2
   nextState CRG_TargetedCreature2
end

state CRG_TargetedCreature2
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState CRG_TargetedCreature3
end

state CRG_TargetedCreature3
   text "You can forge relationships with the other creatures and tribes of your world. Reach out peacefully to make temporary allies, or reach out and give somebody a smack upside the head. Both interactions earn DNA points." cinematics_crg!0x04599f12
   wait -secs 1
   nextState CRG_SnapMomentButton
end


#-----------------------------------

# YouShouldMate
state CRG_YouShouldMate
   description "Mating and evolution"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "Congratulations, Cassanova. Someone is willing to have sex with you. Mind you, it's purely for the propagation of the species. Click your partner (or any member of your species) to set a new evolutionary course for your creature." cinematics_crg!0x04599f13
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -forButton
   nextState CRG_MomentCameraRevert
end

# Healing
state CRG_Healing
   description "Healing"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "Oh, man! You are messed up. What did you do? Never mind. Just get yourself to a nest to heal, quickly. If you're unsure where to go, use your locating call and head for others of your species. Nests are usually nearby." cinematics_crg!0x04599f16
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -forButton
   nextState CRG_MomentCameraRevert
end

# LocatingCall
state CRG_LocatingCall
   description "Locating Call"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "Precious, precious DNA points are only useful if you reproduce before you die, so it's good to mate as often as possible. Very good, indeed. Click your creature to let out a locating call, and find a mate." cinematics_crg!0x04599f17
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -forButton
   nextState CRG_MomentCameraRevert
end

# SameSpeciesInTRG
state CRG_SameSpeciesInTRG
   description "SameSpeciesInTRG"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "SameSpeciesInTRG" cinematics_crg!0x046e8f26
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -forButton
   nextState CRG_MomentCameraRevert
end

# EarnMoreDNA
state CRG_EarnMoreDNA
   description "EarnMoreDNA"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "EarnMoreDNA" cinematics_crg!0x046e8f27
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -forButton
   nextState CRG_MomentCameraRevert
end

# ClickNestToBuild
state CRG_ClickNestToBuild
   description "ClickNestToBuild"
   letterbox -on
   mixevent crg_cin_start 1
   pauseGame
   text "ClickNestToBuild" cinematics_crg!0x046e8f28
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -forButton
   nextState CRG_MomentCameraRevert
end

# Claim Nest
state CRG_ClaimNest
   description "Claim Nest"
   letterbox -on
   letAIRun
   text "Claiming a new nest." cinematics_crg!0x0540222f
   addActor "TheAvatar" avatar
   startCamera -offset 15 -target "TheAvatar" -pitch -.05 -orient -heading 0.4
   wait -forContinue
   mixevent cin_crg_claim_nest 1
end

# End General Moments
######################################################################

######################################################################
# Laid Egg, Enter Editor

state CRG_LaidEgg
   letAIRun
   letterbox -on
   addActor "avatar" avatar
   startcamera -targetOffset (0, 0, .75) -target "avatar" -useRadius -useFootprint -follow -noWait -offset 8 -snap
   setExitState CRG_LaidEggDone
   nextState CRG_LaidEggA
end

state CRG_LaidEggA
   startcamera -targetOffset (0, 0, .75) -target "avatar" -useRadius -useFootprint -follow -noWait -duration 8 -offset 6
   wait -forContinue
   nextState CRG_LaidEggZoom
end


state CRG_LaidEggZoom
   startcamera -target "Egg" -noWait -duration 1 -anchored
   nextState CRG_LaidEggZoomB
   wait -secs 1
end

state CRG_LaidEggZoomB
   startcamera -target "Egg" -useRadius -useFootprint -targetOffset (0, 0, .65) -noWait -duration 3 -offset 6 -anchored
   nextState CRG_LaidEggDone
   wait -secs 1
end

state CRG_LaidEggDone
   disableEscExit
   startEffect "fadeOut" fade_to_black_1 -noWait
   wait -secs 2
   nextState CRG_LaidEggDone2
end

state CRG_LaidEggDone2
   disableEscExit
   sendMessage -id 0x04d9686f  # kEnterCreatureEditor
end


######################################################################
# Avatar Died

# This state is triggered if the avatar dies by combat
state CRG_AvatarDied
   description "Avatar Died"
   letterbox -on
   mixevent crg_cin_death 1
   letAIRun
   text "You died." cinematics_crg!0x04599f18
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -secs 5
   setExitState CRG_Fade_From_Black_Hatch
   nextState CRG_Fade_From_Black_Hatch
end

# This state is triggered if the avatar dies by starvation
state CRG_AvatarDied_Starvation
   description "Avatar Died"
   letterbox -on
   mixevent crg_cin_death 1
   letAIRun
   text "You died." cinematics_crg!0x04599f29
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -secs 5
   setExitState CRG_Fade_From_Black_Hatch
   nextState CRG_Fade_From_Black_Hatch
end

# This state is triggered if the avatar dies by drowning
state CRG_AvatarDied_Drowning
   description "Avatar Died"
   letterbox -on
   mixevent crg_cin_death 1
   letAIRun
   text "You died." cinematics_crg!0x13a29c90
   #addActor "TheAvatar" avatar
   #startCamera -offset 10 -target "TheAvatar" -follow -noWait -fov .5 -sphere
   wait -secs 5
   setExitState CRG_Fade_From_Black_Hatch
   nextState CRG_Fade_From_Black_Hatch
end

state CRG_Fade_From_Black_Hatch
   disableEscExit
   letterbox -on
   sendMessage -id 0x04f60b92  # kRestartAtNest
   startEffect "fadeFromBlack_NoHatch" fade_from_black_1
end

###

state CRG_Fade_From_Black
   disableEscExit
   startEffect "fadeIn" fade_from_black_1 -noWait
   wait -secs 2
end

state CRG_Fade_From_Black_Egg
   disableEscExit
   letAIRun
   letterbox -on
   startCamera -offset 4 -targetOffset (0, 1, 0) -useRadius -useFootprint -target "teacher" -orient -pitch -.1 -heading .5 -snap -noWait
   startEffect "fadeIn" fade_from_black_1 -noWait
   nextState CRG_Fade_From_Black_Egg2
end

state CRG_Fade_From_Black_Egg2
   startCamera -offset 6 -targetOffset (0, 1, 0) -useRadius -useFootprint -target "teacher" -orient -pitch -.1 -heading .5 -duration 7 -noWait
   wait -secs 7
   preserveCinematicCamView
end

# End Avatar Died
######################################################################

######################################################################
# Sea Monster

state CRG_SeaMonster
   letAIRun
   description "Sea Monster"
   letterbox -on
   text "Sea monster coming to get-cha." cinematics_crg!0x0508c713
   addActor "TheAvatar" avatar
   startcamera -target "TheAvatar" -targetOffset (0, .5, 0) -pitch -.1 -heading .4 -offset 100 -snap -noWait -orient -follow -duration 3 -fov .25 -useRadius
   wait -secs 5
end

# End Sea Monster
######################################################################

######################################################################
# Nest Upgrade

state CRG_NestUpgrade
   description "Nest Upgrade"
   letterbox -on
   text "You've upgraded your nest!" cinematics_crg!0x33b4d5ea
   addActor "TheAvatar" avatar
   startcamera -target "TheAvatar" -targetOffset (0, .08, 0) -pitch -.1 -heading .4 -offset 25 -snap -noWait -orient -follow -duration 3 -fov .25 -useRadius
   playAnimation "TheAvatar" (0x040e01e0 0x040e01e1 0x040e01e2) -noWait  # gen_scared_v1-v3
   wait -secs 5
   setExitState CRG_MomentCameraRevert
   nextState CRG_MomentCameraRevert
end

# End Nest Upgrade
######################################################################

######################################################################
# Brain Upgrade Moments

state CRG_BrainUpgrade1
   description "Brain Upgrade 1"
   addActor "TheAvatar" avatar
   clearAreaAroundObject "TheAvatar" 10.0 -animals -snap
   letAIRun -avatarOnly
   startEffect "fadeOut" fade_to_black_quick -noWait
   nextState CRG_BrainUpgrade1a
   startsound music_brain_upgrade -escStop
   wait -secs 1
end

state CRG_BrainUpgrade1a
   letterbox -on
   startEffect "fadeIn" fade_from_black_quick -noWait
   nextState CRG_BrainUpgrade1b
   startcamera -target "TheAvatar" -targetOffset (0, 0, .75) -orient -offset 8 -useRadius -pitch -.05 -heading 0.5 -fov .7 -snap -noWait
end

state CRG_BrainUpgrade1b
   nextState CRG_BrainUpgrade1c
   wait -forContinue
   startcamera -target "TheAvatar" -targetOffset (0, 0, .75) -orient -offset 7 -duration 10 -useRadius -pitch -.05 -heading 0.5 -fov .7 -noWait
end

state CRG_BrainUpgrade1c
   letAIRun -stop
   playAnimation "TheAvatar" 0x0541ba87 # gen_brainup_admire
   nextState CRG_BrainUpgrade1d
end

state CRG_BrainUpgrade1d
   playAnimation "TheAvatar" 0x05405ea1 # gen_brainup_idle_1
   nextState CRG_BrainUpgrade1e
end

state CRG_BrainUpgrade1e
   playAnimation "TheAvatar" 0x05d2bc4a # gen_brainup_react_v1
   nextState CRG_BrainUpgrade1f
end

state CRG_BrainUpgrade1f
   playAnimation "TheAvatar" 0x054075a4 # gen_brainup_celebrate_01
   nextState CRG_BrainUpgrade1g
end

state CRG_BrainUpgrade1g
   stopCamera
  pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState CRG_BrainUpgrade1h
end

state CRG_BrainUpgrade1h
   text "Congratulations! Your creature's brain has evolved to a new level.  You have gained a posse slot." cinematics_crg!0x054076aa
   wait -secs 1
   nextState CRG_BrainUpgrade1i
end

state CRG_BrainUpgrade1i
   wait -forButton
end


####

state CRG_BrainUpgrade2
   description "Brain Upgrade 2"
   addActor "TheAvatar" avatar
   clearAreaAroundObject "TheAvatar" 10.0 -animals -snap
   letAIRun -avatarOnly
   startEffect "fadeOut" fade_to_black_quick -noWait
   nextState CRG_BrainUpgrade2a
   startsound music_brain_upgrade -escStop
   wait -secs 1
end

state CRG_BrainUpgrade2a
   letterbox -on
   startEffect "fadeIn" fade_from_black_quick -noWait
   nextState CRG_BrainUpgrade2b
   startcamera -target "TheAvatar" -targetOffset (0, 0, .75) -orient -offset 8 -useRadius -pitch -.05 -heading 0.5 -fov .7 -snap -noWait
end

state CRG_BrainUpgrade2b
   nextState CRG_BrainUpgrade2c
   wait -forContinue
   startcamera -target "TheAvatar" -targetOffset (0, 0, .75) -orient -offset 7 -duration 10 -useRadius -pitch -.05 -heading 0.5 -fov .7 -noWait
end

state CRG_BrainUpgrade2c
   letAIRun -stop
   playAnimation "TheAvatar" 0x0541ba87 # gen_brainup_admire
   nextState CRG_BrainUpgrade2d
end

state CRG_BrainUpgrade2d
   playAnimation "TheAvatar" 0x055ac810 # gen_brainup_idle_2
   nextState CRG_BrainUpgrade2e
end

state CRG_BrainUpgrade2e
   playAnimation "TheAvatar" 0x05d2bc4b # gen_brainup_react_v2
   nextState CRG_BrainUpgrade2f
end

state CRG_BrainUpgrade2f
   playAnimation "TheAvatar" 0x05597645 # gen_brainup_celebrate_02
   nextState CRG_BrainUpgrade2g
end

state CRG_BrainUpgrade2g
   stopCamera
   pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState CRG_BrainUpgrade2h
end

state CRG_BrainUpgrade2h
   text "Another step towards sentience...  Your brain is larger, your stature grander!  ~br~You can now add a second creature to your pack!" cinematics_crg!0x0541b1d1
   wait -secs 1
   nextState CRG_BrainUpgrade2i
end

state CRG_BrainUpgrade2i
   wait -forButton
end

####

state CRG_BrainUpgrade3
   description "Brain Upgrade 3"
   addActor "TheAvatar" avatar
   clearAreaAroundObject "TheAvatar" 10.0 -animals -snap
   letAIRun -avatarOnly
   nextState CRG_BrainUpgrade3a
   startsound music_brain_upgrade -escStop
   startEffect "fadeOut" fade_to_black_quick -noWait
   wait -secs 1   
end

state CRG_BrainUpgrade3a
   letterbox -on
   startEffect "fadeIn" fade_from_black_quick -noWait
   nextState CRG_BrainUpgrade3b
   startcamera -target "TheAvatar" -targetOffset (0, 0, .75) -orient -offset 8 -useRadius -pitch -.05 -heading 0.5 -fov .7 -snap -noWait
end

state CRG_BrainUpgrade3b
   nextState CRG_BrainUpgrade3c
   wait -forContinue
   startcamera -target "TheAvatar" -targetOffset (0, 0, .75) -orient -offset 7 -duration 10 -useRadius -pitch -.05 -heading 0.5 -fov .7 -noWait
end

state CRG_BrainUpgrade3c
   letAIRun -stop
   playAnimation "TheAvatar" 0x0541ba87 # gen_brainup_admire
   nextState CRG_BrainUpgrade3d
end

state CRG_BrainUpgrade3d
   playAnimation "TheAvatar" 0x055ac811 # gen_brainup_idle_3
   nextState CRG_BrainUpgrade3e
end

state CRG_BrainUpgrade3e
   playAnimation "TheAvatar" 0x05d2bc4c # gen_brainup_react_v3
   nextState CRG_BrainUpgrade3f
end

state CRG_BrainUpgrade3f
   playAnimation "TheAvatar" 0x0559764a # gen_brainup_celebrate_03
   nextState CRG_BrainUpgrade3g
end

state CRG_BrainUpgrade3g
   stopCamera
  pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState CRG_BrainUpgrade3h
end

state CRG_BrainUpgrade3h
   text "Another step towards sentience...  Your brain is larger, your stature grander!  ~br~You can now add a third creature to your pack!" cinematics_crg!0x0541b208
   wait -secs 1
   nextState CRG_BrainUpgrade3i
end

state CRG_BrainUpgrade3i
   wait -forButton
end



####

state CRG_BrainUpgrade4
   description "Brain Upgrade 4"
   addActor "TheAvatar" avatar
   clearAreaAroundObject "TheAvatar" 10.0 -animals -snap
   letAIRun -avatarOnly
   nextState CRG_BrainUpgrade4a
   startsound music_brain_upgrade -escStop
   startEffect "fadeOut" fade_to_black_quick -noWait
   wait -secs 1   
end

state CRG_BrainUpgrade4a
   letterbox -on
   startEffect "fadeIn" fade_from_black_quick -noWait
   nextState CRG_BrainUpgrade4b
   startcamera -target "TheAvatar" -targetOffset (0, 0, .75) -orient -offset 8 -useRadius -pitch -.05 -heading 0.5 -fov .7 -snap -noWait
end

state CRG_BrainUpgrade4b
   nextState CRG_BrainUpgrade4c
   wait -forContinue
   startcamera -target "TheAvatar" -targetOffset (0, 0, .75) -orient -offset 7 -duration 10 -useRadius -pitch -.05 -heading 0.5 -fov .7 -noWait
end

state CRG_BrainUpgrade4c
   letAIRun -stop
   playAnimation "TheAvatar" 0x0541ba87 # gen_brainup_admire
   nextState CRG_BrainUpgrade4d
end

state CRG_BrainUpgrade4d
   playAnimation "TheAvatar" 0x055ac812 # gen_brainup_idle_4
   nextState CRG_BrainUpgrade4e
end

state CRG_BrainUpgrade4e
   playAnimation "TheAvatar" 0x05d2bc4d # gen_brainup_react_v4
   nextState CRG_BrainUpgrade4f
end

state CRG_BrainUpgrade4f
   playAnimation "TheAvatar" 0x0559764d # gen_brainup_celebrate_04
   nextState CRG_BrainUpgrade4g
end

state CRG_BrainUpgrade4g
   stopCamera
  pauseGame -screenEffect -pauseGraphics
   wait -secs .135
   nextState CRG_BrainUpgrade4h
end

state CRG_BrainUpgrade4h
   text "Another step towards sentience...  Your brain is larger, your stature grander!  ~br~You can now evolve to the tribal phase." cinematics_crg!0x0541b19f
   wait -secs 1
   nextState CRG_BrainUpgrade4i
end

state CRG_BrainUpgrade4i
   wait -forButton
end

# End Brain Upgrade
######################################################################