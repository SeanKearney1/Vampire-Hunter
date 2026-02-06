# Cooldown: 10 Minutes  -  12,000
# Duration:  5 Minutes  -   6,000
scoreboard players set @s[scores={VampireAbility2Cooldown=0}] VampireAbility2Cooldown 12000
scoreboard players set @s[scores={VampireAbility2Duration=0}] VampireAbility2Duration 6000

# Getting temporary max health.
execute as @s[scores={VampireAbility2Cooldown=12000}] run scoreboard players set @s MaxHealth 20
execute as @s[scores={VampireAbility2Cooldown=12000}] run scoreboard players set @s OneMoreHitMaxHealth 0
execute as @s[scores={VampireAbility2Cooldown=12000}] run scoreboard players operation @s OneMoreHitMaxHealth += @s MaxHealth
execute as @s[scores={VampireAbility2Cooldown=12000}] run scoreboard players operation @s OneMoreHitMaxHealth += @s OneMoreHit


# Setting max health.
execute as @s[scores={VampireAbility2Cooldown=12000}] run function vampire:vampire/warlord/omh_health

##########################################################
# S E T T I N G   H E A L T H   B A C K   D O W N
##########################################################

execute as @s[scores={VampireAbility2Duration=1}] run attribute @s generic.max_health base set 20 
execute as @s[scores={VampireAbility2Duration=1}] run function vampire:vampire/warlord/omh_damage