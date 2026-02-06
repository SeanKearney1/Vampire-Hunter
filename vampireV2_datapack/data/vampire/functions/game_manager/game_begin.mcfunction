#####################################################
team join Vampire @a[scores={StartAsVampire=1..}]
team join Human @a[team=!Vampire,team=!Ghost]

# Resetting trigger scoreboards (disables them)
scoreboard players reset @a StartGame
scoreboard players reset @a StartAsVampire
# Activating vampire related scoreboard values
execute as @a[team=Vampire] run function vampire:game_manager/startups/init_vampire_scoreboards


#Setting startgame timestamp (teleports players right after and chunks need a second to load vbefore you can place structures)
scoreboard players enable @a StartGameTimeStamp
scoreboard players operation @a StartGameTimeStamp = @a[limit=1] Time
# 20 = 20 ticks / 1 second
scoreboard players add @a StartGameTimeStamp 20 

#Started game variable is now on
data merge storage vampire:game_stats { isGameStarted:1b }


#Setting lives for Humans
scoreboard players set @a[team=Human] HumanLives 3
#Giving humans their books.
execute as @a[team=Human] run function vampire:game_manager/books/human_general
execute as @a[team=Human] run function vampire:game_manager/books/human_spellbook

#Human scoreboard stuff
scoreboard players set @a[team=Human] OmnipotentSpellDuration 0

####################################################
# Ok fuck around time now.
####################################################
worldborder set 2000
effect clear @a
effect give @a blindness 4 1 true
gamemode survival @a
gamerule doDaylightCycle true
####################################################
####################################################

# {Rotation:[180f,0f,0f]}