###############################################################
# S P I R I T   V A M P I R E   A B I L I T I E S
###############################################################
execute if score @s VampireUseSplashPotion matches 1.. if entity @s[scores={SpiritMode=0,Blood=100..},nbt={SelectedItemSlot:4}] run function vampire:vampire/spirit/possesive
execute if score @s VampireUseSplashPotion matches 1.. if entity @s[scores={SpiritMode=0,Blood=400..},nbt={SelectedItemSlot:5}] run function vampire:vampire/spirit/darkness
execute if score @s VampireUseSplashPotion matches 1.. if entity @s[scores={SpiritMode=0,Blood=700..},nbt={SelectedItemSlot:6}] run function vampire:vampire/spirit/your_new_home
scoreboard players set @s VampireUseSplashPotion 0

############################################
# D U R A T I O N   A B I L I T I E S
############################################
execute if score @s VampireAbility1Duration matches 1.. run function vampire:vampire/spirit/possesive
execute if score @s VampireAbility3Duration matches 1.. run function vampire:vampire/spirit/your_new_home


############################################
# S P I R I T   M O D E   A B I L I T I E S
############################################
function vampire:vampire/spirit/spirit_modes/abilities
