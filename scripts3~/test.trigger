state boxtest
   letterbox -on
   text "blah"
   pauseGame -screenEffect
   wait -forButton   
   #nextState boxtest2
end

state boxtest2
   #letterbox -off
   unpauseGame
end

state ballistic
   addActor "TheAvatar" avatar 
   addActor "Buddy1" playerSpecies -initialRelativePosition actor "TheAvatar" (100, -105, 0)
   nextState ballistic2
   letterbox -on
end

state ballistic2
   startCamera -target "Buddy1" -duration 5 -offset 5 -ballistic
   wait -secs 6
end


# CarnivoreEating 
state flipTest
   description "Eating for Carnivores"
   letterbox -on
   text "Your creature has evolved into a carnivore. You can fill it's belly with the less fortunate by clicking on carcasses you find, or by taking a more direct role in the uhh... circle of life." cinematics_crg!0x04599f0a
   addActor "TheAvatar" avatar
   startCamera -offset 100 -pitch -.15 -target "TheAvatar" -follow -noWait -ballistic
   wait -forButton
end

state tester
   #letterbox -off
   letterbox -on
   starteffect "test" cpTest2
   text "got to shot 1"
   #wait -forButton
   nextState tester2
end

state tester2
   wait -secs 10
   text "got to shot 2"
   nextState tester3
   stateDuration 2
end
state tester3
   text "got to shot 3"
   starteffect "test2" cpTest2
   #letterbox -on
end

state CRGTest1
   description "CRG opening moment test"
   letterbox -on
   text "stuff here"
   addActor "TheAvatar" avatar -initialRelativePosition nearestWater "TheAvatar" (10, 0, 0)
   addActor "Buddy1" playerSpecies -initialRelativePosition object "TheAvatar" (-1, 0, 0)
   addActor "Buddy2" playerSpecies -initialRelativePosition object "TheAvatar" (1, 1, 0)
   moveActor "TheAvatar" (0, 0, 0) -relative actorNest "TheAvatar"
   moveActor "Buddy1" (-1, 0, 0) -relative actorNest "TheAvatar"
   moveActor "Buddy2" (1, 0, 0) -relative actorNest "TheAvatar"
   nextState CRGTest2
end
state CRGTest2
   playAnimation "TheAvatar" (0x042a1ca0 0x042a1ca5 0x0418b841)
end

state TRGTest
   description "CRG opening moment test"
   letterbox -on
   text "Test cinematic for TRG shot 1"
   # add actors
   addActor "Protagonist" playerSpecies -initialRelativePosition actorHut "Protagonist" (-10, 0, 0)
   addActor "Buddy1" playerSpecies -initialRelativePosition actorHut "Protagonist" (10, 2, 0)
   addActor "Buddy2" playerSpecies -initialRelativePosition actorHut "Protagonist" (10, 5, 0)
   # move the protagonist next to Buddy1, but face Buddy2
   moveActor "Protagonist" (0, 0, 0) 2.0 -relative actor "Buddy1" -face actor "Buddy2"
   nextState waiter
   
   starteffect "test1" cpTest -target "Protagonist" -offset (0, 0, 10) -noWait #-attached
   starteffect "test2" cpTest -target "Buddy1" -offset (0, 0, 0) -noWait
   starteffect "test3" cpTest -target "Buddy2" -offset (0, 0, 0) -noWait
   
   startcamera -offset 10  -target "Protagonist" -pitch -.1 -heading .1 -roll 0  -noWait -follow #-orient -pitch -.15
end
state waiter
   wait -forButton
   nextState TRGTest_interact
end
state TRGTest_interact
   # turn the "buddies" in place to face the Protagonist
   moveActor "Buddy1" (0, 0, 0) -relative actor "Buddy1" -face actor "Protagonist"
   moveActor "Buddy2" (0, 0, 0) -relative actor "Buddy2" -face actor "Protagonist"
    text "Test cinematic for TRG shot 2"
   nextState TRGTest_end
   stopEffect "test1"
   stopEffect "test2"
   stopEffect "test3"
   startcamera -offset  20  -target "Buddy1" -pitch -.2 -heading .25 -noWait #-roll 400
end
state TRGTest_end
   # have the Protagonist play several animations
   playAnimation "Protagonist" (0x042a1ca0 0x042a1ca5 0x0418b841)
   playAnimation "Buddy1" (0x042a1ca0 0x042a1ca5 0x0418b841)
   playAnimation "Buddy2" (0x042a1ca0 0x042a1ca5 0x0418b841)
   #startcamera -offset 40 -target "Buddy2" -follow -noWait
    text "shot 3"
end

state TRG_Vignette
   description "Testing Vignette for TRG"
   letterbox -on
   text "testing vignette"
   addActor "Chieftain" avatar
   startVignette "Chieftain" "Vignettes_Tribe!t2c_vignette.prop" (0, 0, 0) -relative actorTribe "Chieftain" -face actorHut "Chieftain"
   startCamera -offset 50 -pitch -.1 -target "Chieftain" -duration 1 -noWait -sphere
   wait -forButton
end

state TestAddObject
   description "Testing addObject"
   letterbox -on
   addActor "TheAvatar" avatar
   addObject "MarkerObject" -initialRelativePosition actor "TheAvatar" (0, 15, 0) -face actor "TheAvatar" (0, 0, 0)
   startCamera -offset 50 -pitch -.1 -target "MarkerObject" -duration 1 -noWait -sphere
   wait -forButton
end
