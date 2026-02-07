state GGE_zoom_modal
   wait -secs 500
   letterbox -on
end

state GGE2CLG
  nextState GGE2CLG_2
  letterbox -on
  #startcamera -offset (0, 0, 0) -noWait -snap -fov 1 
end

state GGE2CLG_2
   description "GGE To Cell Game Cinematic"
   starteffect "GGE2CLG" g2c_comet
   startsound music_gge_cell_trans -escStop
   mixevent incelltransition 1
   nextState GGE2CLG_end
   letterbox -on
end

state GGE2CLG_end
   sendMessage -id 0x04065b23 #kGameCinematicsGGE2CLGEnds
end 

state CLG_intro
   letterbox -on
   wait -secs 200
   #startEffect "fade_from_black" fade_from_black_2 -noWait
   startEffect "object_dist" intro_obj_dist -noWait
   #startEffect "comet_chunk" comet_chunk_drift -noWait -persist
   mixevent incelltransition 0
end

