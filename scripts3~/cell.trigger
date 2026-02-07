state goldies_demise
   letterbox -on
   wait -secs 1 
   mixevent cell_cina_start 1
   nextState goldies_demise_2
end

state goldies_demise_2
   wait -secs 6 
   mixevent cell_cinb_start 1
   text "goldies_demise_2" cinematics_clg!0x00000003
   nextState goldies_demise_3
end

state goldies_demise_3
   wait -secs 1 
   mixevent cell_cina_start 1
   text -hide
   nextState goldies_demise_4
end

state goldies_demise_4
   wait -secs 15 
   mixevent cell_cinb_start 1
   text "goldies_demise_4" cinematics_clg!0x00000004
#   wait -forButton
end
