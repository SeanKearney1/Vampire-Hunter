execute at @e[scores={Plague=1..}] run particle minecraft:dust 0 255 0 2 ~ ~1 ~ 0.75 0.75 0.75 0 2 force @s
execute at @e[scores={BlackDeath=1..}] run particle minecraft:dust 255 0 0 2 ~ ~1 ~ 0.75 0.75 0.75 0 2 force @s

# Cooldown: 2 Minutes
scoreboard players set @s[scores={VampireAbility1Cooldown=0}] VampireAbility1Cooldown 2400
scoreboard players set @s[scores={VampireAbility1Duration=0}] VampireAbility1Duration 200