
# 10 locations so far, 0..9
execute if data storage vampire:game_stats { BasesLocation:-1 } store result storage vampire:game_stats BasesLocation int 1 run random value 0..9

# Gather base location data and add them to select storage variables for later use.
function vampire:macros/macro_set_bases_location with storage vampire:game_stats
# Players to base locations
function vampire:macros/macro_players_to_bases with storage vampire:bases
# Spawn bases
function vampire:macros/macro_spawn_bases with storage vampire:bases




# Used as an NAND statement, once both are true, fail.
execute if data storage vampire:game_stats { IsPlacedCastle:1b } if data storage vampire:game_stats { IsPlacedHouse:1b } run data merge storage vampire:game_stats {IsPlacedBases:1b}

# Teleporting players to their armor stands anchor points, setting their spawnpoints, then killing the anchors.
execute unless data storage vampire:game_stats { AlreadyTeleportedVampires:1b } if data storage vampire:game_stats { IsPlacedCastle:1b } run function vampire:game_manager/startups/setup_spawnpoint_castle
execute unless data storage vampire:game_stats { AlreadyTeleportedHumans:1b } if data storage vampire:game_stats { IsPlacedHouse:1b } run function vampire:game_manager/startups/setup_spawnpoint_house

#Logic for only teleporting players to their armor stand anchors once.
execute if data storage vampire:game_stats { IsPlacedCastle:1b } run data merge storage vampire:game_stats { AlreadyTeleportedVampires:1b }
execute if data storage vampire:game_stats { IsPlacedHouse:1b } run data merge storage vampire:game_stats { AlreadyTeleportedHumans:1b }

# Kills any items broken like seeds from grass.
execute if data storage vampire:game_stats { AlreadyTeleportedVampires:1b } if data storage vampire:game_stats { AlreadyTeleportedHumans:1b } run kill @e[type=item]
