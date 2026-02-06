############################################
# N E C R O M A N C E R   A B I L I T I E S
############################################
execute if score @s VampireUseSplashPotion matches 1.. if entity @s[scores={Blood=100..},nbt={SelectedItemSlot:4}] run function vampire:vampire/necromancer/phantom_patrol
execute if score @s VampireUseSplashPotion matches 1.. if entity @s[scores={Blood=400..},nbt={SelectedItemSlot:5}] run function vampire:vampire/necromancer/skeleton_patrol
execute if score @s VampireUseSplashPotion matches 1.. if entity @s[scores={Blood=700..},nbt={SelectedItemSlot:6}] run function vampire:vampire/necromancer/undead_uprising
scoreboard players set @s VampireUseSplashPotion 0

############################################
# D U R A T I O N   A B I L I T I E S
############################################
execute if score @s VampireAbility3Duration matches 1.. run function vampire:vampire/necromancer/undead_uprising