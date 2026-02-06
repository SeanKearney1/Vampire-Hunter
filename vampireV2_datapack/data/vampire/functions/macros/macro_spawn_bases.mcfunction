#################################################################################################
#    For both Humans and Vampires it does the following:
#  First it teleports all Humans/Vampires to the chosen location of House/Castle.
#  Next it attempts to place the House/Castle and stores it's success/failure.
#  ////////////After which it then attempts to teleport the rest of said team to the invisible
#  ////////////armor stand inside each base.
# 
#  This function is ran once per tick until both House/Castle have successfully spawned.
#  This is done because it takes several ticks to load the chunks where the
#  House/Castle needs to spawn. The command will fail if any chunks are unloaded.
#
#   NOTE: the Human House sits two blocks below the ground. The Castle does not!!!
#
#  THE ONLY DIFFERENCE BETWEEN bases_spawn1-X SHOULD BE THE FOUR SETS OF COORDINATES!!!
#
#################################################################################################

################################################################################
# T E L E P O R T I N G    V A M P I R E S   A N D   P L A C I N G   C A S T L E
################################################################################
$execute if data storage vampire:game_stats { IsPlacedCastle:0b } store success storage vampire:game_stats IsPlacedCastle byte 1 run place structure vampire:vampire_castle $(VX) $(VBaseY) $(VZ)
################################################################################
# T E L E P O R T I N G    H U M A N S   A N D   P L A C I N G   H O U S E
################################################################################
$execute if data storage vampire:game_stats { IsPlacedHouse:0b } store success storage vampire:game_stats IsPlacedHouse byte 1 run place template vampire:vampire_hunter_home $(HX) $(HBaseY) $(HZ)
################################################################################
################################################################################