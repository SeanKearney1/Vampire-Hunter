###############################
# C L A S S E S
###############################
# 0: Necromancer
# 1: Plague
# 2: Warlord
# 3: Spirit
###############################

################################################
# G E N E R A L
################################################


# Lives Tracker
# Moved to top to deal with ordering issues with:    # Class Selection
execute as @a[team=Vampire,scores={Deaths=1..}] run function vampire:vampire/general/lives_tracker

# Class Selection
execute as @a[team=Vampire,scores={VampireClass=-1}] run function vampire:vampire/general/vampire_class_selection

# Blood level display
execute as @a[team=Vampire,scores={VampireClass=0..}] as @s run title @s actionbar [{"bold":true,"color":"dark_red","text": "Blood Level: "},{"bold":false,"color":"red","score":{"name":"@s","objective":"Blood"}},{"bold":false,"color":"dark_red","text":"/1,000"}]

# Blood level max
scoreboard players set @a[team=Vampire,scores={Blood=1001..}] Blood 1000
scoreboard players set @a[team=Vampire,scores={Blood=..-1}] Blood 0

#######################################
# C O F F I N   T R A C K E R
#######################################
execute if data storage vampire:game_stats {isCoffinAlive:1b} as @e[type=armor_stand,tag=VampireCastleCoffin] at @s store success storage vampire:game_stats isCoffinAlive byte 1 if block ~ ~ ~ brown_bed



######################################
# B L O O D
######################################
execute as @a[team=Vampire,advancements={vampire:killed_fangable_lvl0=true}] run function vampire:vampire/general/give_lvl0_blood
execute as @a[team=Vampire,advancements={vampire:killed_fangable_lvl1=true}] run function vampire:vampire/general/give_lvl1_blood
execute as @a[team=Vampire,advancements={vampire:killed_fangable_lvl2=true}] run function vampire:vampire/general/give_lvl2_blood
execute as @a[team=Vampire,advancements={vampire:killed_fangable_lvl3=true}] run function vampire:vampire/general/give_lvl3_blood
execute as @a[team=Vampire,advancements={vampire:killed_fangable_lvl4=true}] run function vampire:vampire/general/give_lvl4_blood


################################################
# C O O L D O W N S
################################################
scoreboard players remove @a[team=Vampire,scores={VampireAbility1Cooldown=1..}] VampireAbility1Cooldown 1
scoreboard players remove @a[team=Vampire,scores={VampireAbility2Cooldown=1..}] VampireAbility2Cooldown 1
scoreboard players remove @a[team=Vampire,scores={VampireAbility3Cooldown=1..}] VampireAbility3Cooldown 1

scoreboard players remove @a[team=Vampire,scores={VampireAbility1Duration=1..}] VampireAbility1Duration 1
scoreboard players remove @a[team=Vampire,scores={VampireAbility2Duration=1..}] VampireAbility2Duration 1
scoreboard players remove @a[team=Vampire,scores={VampireAbility3Duration=1..}] VampireAbility3Duration 1

# Needed an extra one for Manifest for the Spirit Vampire.
scoreboard players remove @a[team=Vampire,scores={VampireClass=3,VampireSpiritAbility1Duration=1..}] VampireSpiritAbility1Duration 1

scoreboard players remove @a[team=Vampire,scores={VampireUltimateDuration=1..}] VampireUltimateDuration 1

scoreboard players remove @a[team=Vampire,scores={FangCooldown=1..}] FangCooldown 1
#######################################
# G A R G O Y L E   L O G I C
#######################################
execute as @a[team=Vampire,scores={VampireClass=0..}] at @s if entity @e[type=armor_stand,tag=gargoyleVision,distance=..64] run function vampire:vampire/gargoyles/vision_gargoyle


#Kill gargoyle armor stand items
kill @e[type=item,nbt={Item:{tag:{display:{Name:'{"color":"black","text":"Gargoyle"}'}}}}]

################################################
# K I L L   P O T I O N S
################################################
kill @e[type=potion,tag=vampire]

################################################
# L O A D O U T S
################################################
execute as @a[team=Vampire,scores={VampireClass=0..}] run function vampire:vampire/general/loadout
execute as @a[team=Vampire,scores={VampireClass=0}] run function vampire:vampire/necromancer/loadout
execute as @a[team=Vampire,scores={VampireClass=1}] run function vampire:vampire/plague/loadout
execute as @a[team=Vampire,scores={VampireClass=2}] run function vampire:vampire/warlord/loadout
execute as @a[team=Vampire,scores={VampireClass=3}] run function vampire:vampire/spirit/loadout

################################################
# P A S S I V E S
################################################
execute as @a[team=Vampire] run function vampire:vampire/general/passive
execute as @a[team=Vampire,scores={VampireClass=0}] run function vampire:vampire/necromancer/passive
execute as @a[team=Vampire,scores={VampireClass=1}] run function vampire:vampire/plague/passive
execute as @a[team=Vampire,scores={VampireClass=2}] run function vampire:vampire/warlord/passive
execute as @a[team=Vampire,scores={VampireClass=3}] run function vampire:vampire/spirit/passive
################################################
# A B I L I T I E S
################################################
execute as @a[team=Vampire,scores={VampireClass=0..}] run function vampire:vampire/general/abilities
execute as @a[team=Vampire,scores={VampireClass=0}] run function vampire:vampire/necromancer/abilities
execute as @a[team=Vampire,scores={VampireClass=1}] run function vampire:vampire/plague/abilities
execute as @a[team=Vampire,scores={VampireClass=2}] run function vampire:vampire/warlord/abilities
execute as @a[team=Vampire,scores={VampireClass=3}] run function vampire:vampire/spirit/abilities
################################################
# U L T I M A T E S
################################################

execute as @a[team=Vampire,scores={VampireClass=0,VampireUseLingerPotion=1..}] run function vampire:vampire/necromancer/goliath
execute as @a[team=Vampire,scores={VampireClass=1,VampireUseLingerPotion=1..}] run function vampire:vampire/plague/black_death
execute as @a[team=Vampire,scores={VampireClass=2,VampireUseLingerPotion=1..}] run function vampire:vampire/warlord/trembling_fear
execute as @a[team=Vampire,scores={VampireClass=3,VampireUseLingerPotion=1..}] run function vampire:vampire/spirit/scaredcrow

####################################################
# U L T I M A T E S   W I T H   D U R A T I O N S
####################################################
# VampireUseLingerPotion=0 so it doesn't run twice on the first tick.
execute as @a[team=Vampire,scores={VampireClass=0,VampireUseLingerPotion=0,VampireUltimateDuration=1..}] run function vampire:vampire/necromancer/goliath



#########################################
# K I N G  V A M P I R E S
#########################################
# King status
execute as @a[team=Vampire,scores={VampireKingdex=0,Blood=1000..}] run function vampire:vampire/general/king_vampire/new_king_vampire

execute as @a[team=Vampire,scores={VampireKingdex=1..}] at @s run function vampire:vampire/general/king_vampire/king_vampire



####################################################
# M I S C
####################################################
# Warning particle effect for giants.
execute as @e[type=armor_stand,tag=Goliath] at @s run particle minecraft:dust 1 0 0 2 ~ ~ ~ 2 0 2 10 10 force @a

#Update possessed, victims locations
execute as @e[type=#vampire:possessable,scores={SpiritIndex=0..}] unless entity @s[scores={VampireClass=-1..}] run function vampire:vampire/spirit/spirit_modes/update_spirit_victim_pos

# Spirit Gargoyle destroyed

execute at @e[type=item,nbt={Item:{tag:{display:{Name:'{"color":"#999933","text":"Spirit Gargoyle"}'}}}}] as @a[team=Vampire,scores={VampireClass=3,SpiritMode=1..}] run function vampire:vampire/spirit/spirit_modes/statue_broken