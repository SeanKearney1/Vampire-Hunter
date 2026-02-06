

# Vision Scarecrow
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"dark_purple","text":"Vision Scarecrow"}'}] unless entity @s[tag=scarecrowVision] at @s run function vampire:human/scarecrows/vision_scarecrow/create
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"dark_purple","text":"Vision Scarecrow"}'}] unless entity @s[tag=scarecrowVision] run kill @s
# Blood Scarecrow
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"dark_red","text":"Blood Scarecrow"}'}] unless entity @s[tag=scarecrowBlood] at @s run function vampire:human/scarecrows/blood_scarecrow/create
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"dark_red","text":"Blood Scarecrow"}'}] unless entity @s[tag=scarecrowBlood] run kill @s
# Medical Scarecrow
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"red","text":"Medical Scarecrow"}'}] unless entity @s[tag=scarecrowMedical] at @s run function vampire:human/scarecrows/medical_scarecrow/create
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"red","text":"Medical Scarecrow"}'}] unless entity @s[tag=scarecrowMedical] run kill @s
# Flight Scarecrow
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"aqua","text":"Flight Scarecrow"}'}] unless entity @s[tag=scarecrowFlight] at @s run function vampire:human/scarecrows/flight_scarecrow/create
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"aqua","text":"Flight Scarecrow"}'}] unless entity @s[tag=scarecrowFlight] run kill @s
# Sunlight Scarecrow
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"yellow","text":"Sunlight Scarecrow"}'}] unless entity @s[tag=scarecrowSunlight] at @s run function vampire:human/scarecrows/sunlight_scarecrow/create
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"yellow","text":"Sunlight Scarecrow"}'}] unless entity @s[tag=scarecrowSunlight] run kill @s
# Buff Scarecrow
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"blue","text":"Buff Scarecrow"}'}] unless entity @s[tag=scarecrowBuff] at @s run function vampire:human/scarecrows/buff_scarecrow/create
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"blue","text":"Buff Scarecrow"}'}] unless entity @s[tag=scarecrowBuff] run kill @s
# Spirit Scarecrow
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"dark_aqua","text":"Spirit Scarecrow"}'}] unless entity @s[tag=scarecrowSpirit] at @s run function vampire:human/scarecrows/spirit_scarecrow/create
execute as @e[type=armor_stand,nbt={CustomName:'{"color":"dark_aqua","text":"Spirit Scarecrow"}'}] unless entity @s[tag=scarecrowSpirit] run kill @s