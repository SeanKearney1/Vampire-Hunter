#################################################################
# S L O W N E S S   S P E L L   R E C I P E
#################################################################
# 1 Bat Blood
# 1 Glass Bottle
# 32 String
#################################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:glass_bottle"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:string",Count:32b}},distance=..1] as @s at @s run function vampire:human/spells/logic/spell_slowness
