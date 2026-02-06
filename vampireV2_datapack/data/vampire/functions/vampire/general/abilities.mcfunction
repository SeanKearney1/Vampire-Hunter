#################################################
# S P E E D   A N D   J U M P   T O G G L E
#################################################
execute if score @s VampireUseXPBottle matches 1.. if entity @s[nbt={SelectedItemSlot:1,Inventory:[{Slot:1b,id:"minecraft:experience_bottle",tag:{Tags:["vampire"]}}]}] run function vampire:vampire/general/toggle_speed_jump
#############
# F A N G S
#############
#execute if entity @s[nbt={SelectedItemSlot:1}] run function vampire:vampire/general/fang
###############
# C L A W S
###############
execute if entity @s[nbt={SelectedItemSlot:3,Inventory:[{Slot:3b,id:"minecraft:shears",tag:{Tags:["vampire"]}}]}] run function vampire:vampire/general/claw
###############
# F L I G H T
###############
execute at @s unless entity @e[type=armor_stand,tag=scarecrowFlight,distance=..128] unless entity @s[scores={VampireClass=2}] unless entity @s[scores={VampireUsedRocket=1..}] run item replace entity @s[nbt={FallFlying:1b},scores={Blood=100..,VampireFlightDisabled=..0}] weapon.offhand with minecraft:firework_rocket{Fireworks:{Flight:-1},display:{Name:'[{"text":"The Flighterator 1000","italic":true}]'},Tags:["vampire"]}
item replace entity @s[nbt={FallFlying:0b}] weapon.offhand with minecraft:air
scoreboard players set @s[nbt={FallFlying:0b}] VampireUsedRocket 0