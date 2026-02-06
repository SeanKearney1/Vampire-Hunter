#################################################################
# H E A L I N G   P O T I O N   S P E L L   R E C I P E
#################################################################
# 1 Bat Blood
# 1 Glass Bottle
# 1 Sugar
#################################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:glass_bottle"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:sugar"}},distance=..1] as @s at @s run function vampire:human/spells/logic/spell_healing
