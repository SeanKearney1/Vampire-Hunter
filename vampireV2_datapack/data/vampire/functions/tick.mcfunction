#############################################################
# P R E   G A M E
#############################################################
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:0b,GameWinner:-1 } run function vampire:game_manager/pre_game
#############################################################
# G A M E   S T A R T
#############################################################

execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b,IsPlacedBases:0b } run function vampire:game_manager/startups/setup_bases

##########################################################################################################################

#############################################################
# P O S T   G A M E
#############################################################

execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b } unless data storage vampire:game_stats { GameWinner:-1 } run function vampire:game_manager/game_end
execute unless data storage vampire:game_stats { GameWinner:-1 } run function vampire:game_manager/game_end_fireworks/game_end_fireworks


##########################################################################################################################

#############################################################
# D U R I N G   G A M E
#############################################################

#Checking for people not on any team.
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b } run team join Human @a[team=!Ghost,team=!Human,team=!Vampire]

#Making sure there is more than one player on the server.
execute store result storage vampire:game_stats PlayerCount int 1 if entity @a

#Checking for a win.
execute unless data storage vampire:game_stats {PlayerCount:1} unless data storage vampire:game_stats {PlayerCount:0} if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b,GameWinner:-1 } unless entity @a[team=Human] run data merge storage vampire:game_stats {GameWinner:0}
execute unless data storage vampire:game_stats {PlayerCount:1} unless data storage vampire:game_stats {PlayerCount:0} if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b,GameWinner:-1 } unless entity @a[team=Vampire] run data merge storage vampire:game_stats {GameWinner:1}



#############################################################


#############################################################
# G A M E   P A U S E D
#############################################################

execute if data storage vampire:game_stats {isGameResumed:0b} run function vampire:game_manager/game_paused
execute if data storage vampire:game_stats {isGameResumed:0b} as @a[scores={UnPauseGame=1..}] run function vampire:game_manager/game_resume







#############################################################
# C L A S S   L O G I C
#############################################################
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b } run function vampire:vampire/vampire_logic
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b } run function vampire:human/human_logic
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b } run function vampire:game_manager/ghost_logic
#############################################################
#############################################################




#############################################################
# M I S C
#############################################################
# This is mainly for code needed to run for certain abilities
# that need to run from an entities perspective, making it
# bad to run this code once per tick for each vampire.

# Update time score.
execute store result score @a Time run time query gametime
execute store result score @a DayTime run time query daytime

# Kill any vampire tagged entities.
kill @e[type=potion,nbt={Item:{tag:{Tags:["vampire"]}}}]
kill @e[type=experience_bottle,nbt={Item:{tag:{Tags:["vampire"]}}}]
kill @e[type=item,nbt={Item:{tag:{Tags:["vampire"]}}}]

# Undead are on vampire team.
team join Vampire @e[type=#vampire:undead,team=!Vampire]
team join Vampire @e[type=!armor_stand,tag=Goliath]

# Logic for mobs that should chase from far away
execute if data storage vampire:game_stats {isGameResumed:1b} as @e[tag=AngryMob] run function vampire:vampire/general/angry_mob

################################
# G I A N T
################################
# Updating location for giant and its hitbox (invisible slime)
execute if data storage vampire:game_stats {isGameResumed:1b} as @e[type=giant,tag=Goliath] run teleport @s @e[type=zombie,tag=Goliath,limit=1,sort=nearest]
execute if data storage vampire:game_stats {isGameResumed:1b} as @e[type=slime,tag=Goliath] run teleport @s @e[type=zombie,tag=Goliath,limit=1,sort=nearest]

execute if data storage vampire:game_stats {isGameResumed:1b} as @e[type=giant,tag=Goliath] run data modify entity @s Rotation set from entity @e[type=zombie,tag=Goliath,limit=1,sort=nearest] Rotation
execute if data storage vampire:game_stats {isGameResumed:1b} as @e[type=slime,tag=Goliath] run data modify entity @s Rotation set from entity @e[type=zombie,tag=Goliath,limit=1,sort=nearest] Rotation

# Kill extra mobs when giant is dead.
execute if data storage vampire:game_stats {isGameResumed:1b} as @e[type=zombie,tag=Goliath] at @s unless entity @e[type=giant,tag=Goliath,distance=..10] run tp @s ~ ~-1000 ~
execute if data storage vampire:game_stats {isGameResumed:1b} as @e[type=slime, tag=Goliath] at @s unless entity @e[type=giant,tag=Goliath,distance=..10] run tp @s ~ ~-1000 ~

### # # #  ### ### # # ## ## ####
### # # # #
 #######
# Destroy nearby blocks
execute if data storage vampire:game_stats {isGameResumed:1b} as @e[type=giant,tag=Goliath] at @s run fill ~-3 ~ ~-3 ~3 ~12 ~3 air destroy

##############################
# Claw logic
##############################
# Teleporting clawed entity
execute if data storage vampire:game_stats {isGameResumed:1b} as @a[team=Vampire,nbt={SelectedItemSlot:3}] at @s run tp @e[tag=clawed,sort=nearest,limit=1] ^ ^ ^-1

# Giving clawed entity slow falling in case of weird ground collisions.
execute if data storage vampire:game_stats {isGameResumed:1b} run effect give @e[tag=clawed] slow_falling 1 0 true

# Entity is no longer being clawed.
execute if data storage vampire:game_stats {isGameResumed:1b} as @e[tag=clawed] at @s unless entity @a[team=Vampire,nbt={SelectedItemSlot:3},distance=..6] run tag @s remove clawed
##############################



##############################
# P L A G U E
##############################
# Plague
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b } as @e[type=#vampire:plague,scores={Plague=1..}] at @s run function vampire:vampire/general/plague
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b } run scoreboard players remove @e[type=#vampire:plague,scores={PlagueImmunityCooldown=1..}] PlagueImmunityCooldown 1
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:0b } run scoreboard players reset @e[scores={Plague=1..}] Plague

##############################
# B L A C K   D E A T H
##############################
# Black Death
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:1b } as @e[type=#vampire:plague,scores={BlackDeath=1..}] at @s run function vampire:vampire/general/black_death
execute if data storage vampire:game_stats { isGameResumed:1b,isGameStarted:0b } run scoreboard players reset @e[scores={BlackDeath=1..}] BlackDeath


#############################################################
#############################################################



###########################################################
# V A M P I R I C    S L O W N E S S    P O T I O N
###########################################################

effect clear @e[team=!Vampire,nbt={active_effects:[{id:"minecraft:unluck",amplifier:3b}]}] slowness
effect clear @e[team=!Vampire,nbt={active_effects:[{id:"minecraft:unluck",amplifier:3b}]}] unluck

scoreboard players set @a[team=Vampire,nbt={active_effects:[{id:"minecraft:unluck",amplifier:3b}]}] VampireToggleSJ 0