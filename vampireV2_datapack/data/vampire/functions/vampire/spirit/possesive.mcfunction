#####################################################################
# Foreloading chunk 4 ticks prior to allow the game to load in the 
# current victim (if one.)

# Cooldown: 1 Minute
scoreboard players set @s[scores={VampireAbility1Cooldown=0}] VampireAbility1Cooldown 1200

scoreboard players set @s[scores={VampireAbility1Duration=0}] VampireAbility1Duration 5
# Getting coords of victim to forceload chun kin case victim is not loaded.
execute if score @s VampireAbility1Duration matches 5 run execute store result storage vampire:spirit_victim_temp X int 0.1 run scoreboard players get @s SpiritVictimX
execute if score @s VampireAbility1Duration matches 5 run execute store result storage vampire:spirit_victim_temp Z int 0.1 run scoreboard players get @s SpiritVictimZ

execute if score @s VampireAbility1Duration matches 5 run function vampire:macros/macro_forceload_add with storage vampire:spirit_victim_temp

#####################################################################



############################################################
# P O S S E S S   P O S S I B L E   N E W   V I C T I M
############################################################
execute if score @s VampireAbility1Duration matches 1 at @s run function vampire:vampire/spirit/spirit_modes/new_possesed_victim



#################################
# S P E C T A T E   V I C T I M
#################################

# If the Vampire has a SppiritVictim score
# put the vampire into spirit mode.
# If a success, begin moving player into "spectate" mode
#execute as @e[scores={SpiritIndex=0..}] unless entity @s[scores={VampireClass=-1..}] if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3,VampireAbility1Duration=1},limit=1] SpiritIndex as @a[team=Vampire,scores={VampireClass=3,VampireAbility1Duration=1},limit=1] run function vampire:vampire/spirit/spirit_modes/entering_spirit_mode

execute as @s[scores={VampireAbility1Duration=1,SpiritVictimY=-2147483648..2147483647}] run function vampire:vampire/spirit/spirit_modes/entering_spirit_mode


# Remove forceloaded chunk.
execute if score @s VampireAbility1Duration matches 1 run function vampire:macros/macro_forceload_remove with storage vampire:spirit_victim_temp

# Removing temporary storage.
execute if score @s VampireAbility1Duration matches 1 run data remove storage vampire:spirit_victim_temp X
execute if score @s VampireAbility1Duration matches 1 run data remove storage vampire:spirit_victim_temp Z