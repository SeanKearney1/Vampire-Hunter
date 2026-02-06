#######################################
# L I V E S   T R A C K E R
#######################################
execute as @a[team=Human,scores={Deaths=1..}] run scoreboard players remove @s HumanLives 1
execute as @a[team=Human,scores={Deaths=1..}] run scoreboard players set @s Plague 0
execute as @a[team=Human,scores={Deaths=1..}] run scoreboard players set @s BlackDeath 0
execute as @a[team=Human,scores={Deaths=1..}] run scoreboard players set @s Deaths 0
execute as @a[team=Human,scores={HumanLives=..0}] at @s run function vampire:game_manager/convert_ghost
#######################################

#######################################
# K I L L E D    V A M P I R E
#######################################
execute if entity @a[team=Human,advancements={vampire:killed_vampire=true}] run scoreboard players add @a[team=Human,scores={HumanLives=1..}] HumanLives 1
execute if entity @a[team=Human,advancements={vampire:killed_vampire=true}] run tellraw @a[team=Human] [{"text":"[Server] "},{"text":" A Vampire has been killed!!! +1 extra life!!!","color":"aqua"}]
advancement revoke @a[team=Human,advancements={vampire:killed_vampire=true}] only vampire:killed_vampire

#######################################
# C O N V E R T   H U M A N
#######################################
execute as @a[team=Human,scores={HumanDrinkPotion=1..}] run function vampire:vampire/general/convert_human
#######################################



#######################################
# S P E L L   L O G I C
#######################################
# Crafting logic
execute as @e[type=item,nbt={Item:{id:"minecraft:red_dye",tag:{Tags:"batBlood"}}}] at @s run function vampire:human/spells/magic_cauldron


#######################################
# S C A R E C R O W   L O G I C
#######################################
execute as @e[type=armor_stand,tag=scarecrowVision] run function vampire:human/scarecrows/vision_scarecrow/logic
execute as @e[type=armor_stand,tag=scarecrowBlood] run function vampire:human/scarecrows/blood_scarecrow/logic
execute as @e[type=armor_stand,tag=scarecrowMedical] run function vampire:human/scarecrows/medical_scarecrow/logic
execute as @e[type=armor_stand,tag=scarecrowFlight] run function vampire:human/scarecrows/flight_scarecrow/logic
execute as @e[type=armor_stand,tag=scarecrowSunlight] run function vampire:human/scarecrows/sunlight_scarecrow/logic
execute as @e[type=armor_stand,tag=scarecrowBuff] run function vampire:human/scarecrows/buff_scarecrow/logic
execute as @e[type=armor_stand,tag=scarecrowSpirit] run function vampire:human/scarecrows/spirit_scarecrow/logic

# Spawn scarecrows
function vampire:human/scarecrows/spawn_scarecrows

# Scarecrow item cleanup
function vampire:human/scarecrows/cleanup_scarecrow_items




###########################################################
# V A M P I R I C    S T R E N G T H    P O T I O N
###########################################################

execute as @a[team=Human,nbt={active_effects:[{id:"minecraft:speed",amplifier:4b},{id:"minecraft:jump_boost",amplifier:4b},{id:"minecraft:night_vision"}]}] at @s if predicate vampire:sunlight run damage @s 3 on_fire



###########################################################
# O M N I P O T E N T    P O T I O N   L O G I C
###########################################################
execute as @a[team=Human,scores={OmnipotentSpellDuration=1..}] run function vampire:human/spells/logic/spell_omnipotence
scoreboard players remove @a[team=Human,scores={OmnipotentSpellDuration=1..}] OmnipotentSpellDuration 1

# Omnipotent Statue destroyed
execute at @e[type=item,nbt={Item:{tag:{display:{Name:'{"color":"#999933","text":"Omnipotent Statue"}'}}}}] as @a[team=Human,scores={OmnipotentSpellDuration=1..}] run function vampire:human/spells/logic/statue_broken