#############################################################################################################################
execute if data storage vampire:game_stats { IsPlacedCastle:0b } run tp @a[team=Vampire,tag=FirstVampire,limit=1] -540 -60 754
#############################################################################################################################
execute if data storage vampire:game_stats { IsPlacedHouse:0b } run tp @a[team=Human,tag=FirstHuman,limit=1] -330 -60 -400
#############################################################################################################################
execute if score @a[limit=1] StartGameTimeStamp < @a[limit=1] Time run function vampire:game_manager/base_locations/bases_spawn9