#################################################################
# O M N I P O T E N C E   P O T I O N   S P E L L   R E C I P E
#################################################################
# 1 Bat Blood
# 1 Charcoal
# 2 Ender Pearls
#################################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:charcoal"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:ender_pearl",Count:2b}},distance=..1] as @s at @s run function vampire:human/spells/logic/spell_omnipotence
