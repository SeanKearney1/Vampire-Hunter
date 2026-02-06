#####################################################################
# S T A R T U P   G A M E M O D E   L O G I C
#####################################################################
# First line is because startup_storages hasn't been run yet,
# so it's checking if it is either 0 or 1, and if not, it's
# not been created yet.
execute unless data storage vampire:game_stats {isFirstLoad:0b} unless data storage vampire:game_stats {isFirstLoad:1b} run data merge storage vampire:game_stats {isFirstLoad:1b}

# Initializes the scoreboards, teams, storages, and gamerules.
execute if data storage vampire:game_stats {isFirstLoad:1b} run function vampire:game_manager/startups/startup_scoreboards
execute if data storage vampire:game_stats {isFirstLoad:1b} run function vampire:game_manager/startups/startup_teams
execute if data storage vampire:game_stats {isFirstLoad:1b} run function vampire:game_manager/startups/startup_storages
execute if data storage vampire:game_stats {isFirstLoad:1b} run function vampire:game_manager/startups/startup_commands
execute if data storage vampire:game_stats {isFirstLoad:1b} run function vampire:game_manager/startups/startup_bossbars

# If the game has already been going, pause.
execute if data storage vampire:game_stats {isGameStarted:1b,isFirstLoad:0b} run data merge storage vampire:game_stats {isGameResumed:0b}

# Switch isFirstLoad to false.
execute if data storage vampire:game_stats {isFirstLoad:1b} run data merge storage vampire:game_stats {isFirstLoad:0b}
#####################################################################
#####################################################################