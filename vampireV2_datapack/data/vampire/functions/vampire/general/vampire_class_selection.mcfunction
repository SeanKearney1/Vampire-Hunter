#############################################
# M I S C
#############################################
# Removes flickering as title constantly resets itself.
title @s[scores={VampireNULLFadeTitle=0}] times 0 1 20
scoreboard players set @s VampireNULLFadeTitle 1
#############################################

#############################################
# L O A D O U T
#############################################

item replace entity @s hotbar.0 with skeleton_skull{Tags:["vampire"],display:{Name:'[{"text":"Necromancer","italic":false,"color":"#b1b1b1"}]'}}
item replace entity @s hotbar.1 with poisonous_potato{Tags:["vampire"],display:{Name:'[{"text":"Plague Doctor","italic":false,"color":"#5a9709"}]'}}
item replace entity @s hotbar.2 with iron_axe{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Warlord","italic":false,"color":"#e40808"}]'},HideFlags:4}
item replace entity @s hotbar.3 with nether_star{Tags:["vampire"],display:{Name:'[{"text":"Spirit Vampire","italic":false,"color":"#069bd6"}]'}}
item replace entity @s hotbar.4 with red_stained_glass_pane{Tags:["vampire"],display:{Name:'[{"text":""}]'}}
item replace entity @s hotbar.5 with red_stained_glass_pane{Tags:["vampire"],display:{Name:'[{"text":""}]'}}
item replace entity @s hotbar.6 with red_stained_glass_pane{Tags:["vampire"],display:{Name:'[{"text":""}]'}}
item replace entity @s hotbar.7 with red_stained_glass_pane{Tags:["vampire"],display:{Name:'[{"text":""}]'}}
item replace entity @s hotbar.8 with red_stained_glass_pane{Tags:["vampire"],display:{Name:'[{"text":""}]'}}

title @s actionbar {"text":"CROUCH to select class.","color":"red"}

#############################################
# H O V E R   N E C R O M A N C E R
#############################################
execute if entity @s[ nbt={SelectedItemSlot:0}] run title @s title {"text":"Necromancer","color":"#b1b1b1"}
execute if entity @s[ nbt={SelectedItemSlot:0}] run title @s subtitle {"text":"Summon the undead to do your bidding.","color":"#707070"}

#############################################
# H O V E R   P L A G U E
#############################################
execute if entity @s[ nbt={SelectedItemSlot:1}] run title @s title {"text":"Plague Doctor","color":"#5a9709"}
execute if entity @s[ nbt={SelectedItemSlot:1}] run title @s subtitle {"text":"Spread disease to everything that moves.","color":"#467706"}

#############################################
# H O V E R   W A R L O R D
#############################################
execute if entity @s[ nbt={SelectedItemSlot:2}] run title @s title {"text":"Warlord","color":"#e40808"}
execute if entity @s[ nbt={SelectedItemSlot:2}] run title @s subtitle {"text":"Gain strength through blood.","color":"#aa0808"}

#############################################
# H O V E R   S P I R I T
#############################################
execute if entity @s[ nbt={SelectedItemSlot:3}] run title @s title {"text":"Spirit Vampire","color":"#069bd6"}
execute if entity @s[ nbt={SelectedItemSlot:3}] run title @s subtitle {"text":"Possess the minds of others.","color":"#0782b3"}



#############################################
# S E L E C T   C L A S S
#############################################

execute if score @s VampireNULLCrouch matches 1.. if entity @s[ nbt={SelectedItemSlot:0}] run scoreboard players set @s VampireClass 0
execute if score @s VampireNULLCrouch matches 1.. if entity @s[ nbt={SelectedItemSlot:1}] run scoreboard players set @s VampireClass 1
execute if score @s VampireNULLCrouch matches 1.. if entity @s[ nbt={SelectedItemSlot:2}] run scoreboard players set @s VampireClass 2
execute if score @s VampireNULLCrouch matches 1.. if entity @s[ nbt={SelectedItemSlot:3}] run scoreboard players set @s VampireClass 3
execute if score @s VampireClass matches 1.. run clear @s
execute if score @s VampireNULLCrouch matches 1.. run scoreboard players set @s VampireNULLCrouch 0