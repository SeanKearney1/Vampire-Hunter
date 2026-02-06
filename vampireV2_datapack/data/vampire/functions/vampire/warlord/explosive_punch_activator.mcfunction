#######################################
# T H R E W   P O T I O N
#######################################
execute if score @s VampireUseSplashPotion matches 1.. if entity @s[scores={Blood=700..},nbt={SelectedItemSlot:6}] run scoreboard players set @s ExplosivePunchStatus 1
execute if score @s VampireUseSplashPotion matches 1.. if entity @s[scores={Blood=700..},nbt={SelectedItemSlot:6}] run scoreboard players set @s[scores={VampireAbility3Cooldown=0}] VampireAbility3Cooldown 200


#######################################
# If the player has thrown the potion
# and has now made a punch, run function.

execute as @s[scores={ExplosivePunch=1..,ExplosivePunchStatus=1..}] run function vampire:vampire/warlord/explosive_punch


#######################################
# Resets punch counter
#########################
scoreboard players set @s ExplosivePunch 0
