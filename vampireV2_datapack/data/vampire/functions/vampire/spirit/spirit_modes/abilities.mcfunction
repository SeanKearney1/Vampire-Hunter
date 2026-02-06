###############################################################
# S P I R I T   M O D E   A B I L I T I E S
###############################################################
execute if score @s SpiritCrouch matches 1 if entity @s[scores={SpiritMode=5..,VampireSpiritAbility2Duration=0},nbt={SelectedItemSlot:0}] run function vampire:vampire/general/toggle_speed_jump

execute if score @s SpiritCrouch matches 1 if entity @s[scores={SpiritMode=3..,VampireSpiritAbility2Duration=0,Blood=100..},nbt={SelectedItemSlot:1}] run function vampire:vampire/spirit/possesive
execute if score @s SpiritCrouch matches 1 if entity @s[scores={SpiritMode=6..,VampireSpiritAbility2Duration=0,Blood=400..},nbt={SelectedItemSlot:2}] run function vampire:vampire/spirit/darkness
execute if score @s SpiritCrouch matches 1 if entity @s[scores={SpiritMode=7..,VampireSpiritAbility2Duration=0,Blood=700..},nbt={SelectedItemSlot:3}] run function vampire:vampire/spirit/your_new_home

execute if score @s SpiritCrouch matches 1 if entity @s[scores={SpiritMode=8..,VampireSpiritAbility2Duration=0},nbt={SelectedItemSlot:4}] run function vampire:vampire/spirit/spirit_modes/advanced_spirit_mode
execute if score @s SpiritCrouch matches 1 if entity @s[scores={SpiritMode=9..,VampireSpiritAbility2Duration=0},nbt={SelectedItemSlot:5}] run function vampire:vampire/spirit/spirit_modes/manifest
execute if score @s SpiritCrouch matches 1 if entity @s[scores={SpiritMode=3..,VampireSpiritAbility2Duration=0},nbt={SelectedItemSlot:7}] run function vampire:vampire/spirit/spirit_modes/toggle_spirit_control

execute if score @s SpiritCrouch matches 1 if entity @s[scores={SpiritMode=1..,VampireSpiritAbility2Duration=0},nbt={SelectedItemSlot:8}] run function vampire:vampire/spirit/spirit_modes/exit_spirit_mode

###############################################################
# D U R A T I O N   M O D E   A B I L I T I E S
###############################################################
execute if score @s VampireSpiritAbility1Duration matches 1.. run function vampire:vampire/spirit/spirit_modes/manifest
execute if score @s VampireSpiritAbility2Duration matches 1.. run function vampire:vampire/spirit/spirit_modes/advanced_spirit_mode

#####################################
# C R O U C H   L O G I C
#####################################

execute if score @s[scores={SpiritCrouch=1..}] SpiritCrouch = @s SpiritCrouchTracker run scoreboard players set @s SpiritCrouch 0
scoreboard players operation @s[scores={SpiritCrouch=1..}] SpiritCrouchTracker = @s SpiritCrouch