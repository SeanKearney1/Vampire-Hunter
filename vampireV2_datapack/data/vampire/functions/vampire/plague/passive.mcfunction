#########################################
# B U R N  I N  S U N L I G H T
#########################################
execute at @s if predicate vampire:sunlight run damage @s 3 on_fire
##################################################################
# S P R E A D   T H E   P L A G U E  /  B L A C K   D E A T H
##################################################################
# Plague / Black Death
###################################################################
# Normal
execute at @s[scores={VampireUsedUltimate=0}] if score @s VampireAbility2Duration matches ..0 as @e[type=#vampire:plague,distance=..2] unless entity @s[gamemode=spectator] unless entity @s[scores={VampireClass=-1..}] unless entity @s[scores={Plague=1..}] at @s unless entity @e[type=armor_stand,tag=scarecrowMedical,distance=..16] run function vampire:vampire/general/new_plague_victim
execute at @s[scores={VampireUsedUltimate=1}] if score @s VampireAbility2Duration matches ..0 as @e[type=#vampire:plague,distance=..2] unless entity @s[gamemode=spectator] unless entity @s[scores={VampireClass=-1..}] unless entity @s[scores={BlackDeath=1..}] at @s unless entity @e[type=armor_stand,tag=scarecrowMedical,distance=..16] run function vampire:vampire/general/new_black_death_victim

# Ability: Contagion
execute at @s[scores={VampireUsedUltimate=0}] if score @s VampireAbility2Duration matches 1.. as @e[type=#vampire:plague,distance=..16] unless entity @s[gamemode=spectator] unless entity @s[scores={VampireClass=-1..}] unless entity @s[scores={Plague=1..}] at @s unless entity @e[type=armor_stand,tag=scarecrowMedical,distance=..16] run function vampire:vampire/general/new_plague_victim
execute at @s[scores={VampireUsedUltimate=1}] if score @s VampireAbility2Duration matches 1.. as @e[type=#vampire:plague,distance=..16] unless entity @s[gamemode=spectator] unless entity @s[scores={VampireClass=-1..}] unless entity @s[scores={BlackDeath=1..}] at @s unless entity @e[type=armor_stand,tag=scarecrowMedical,distance=..16] run function vampire:vampire/general/new_black_death_victim

#########################################
# J U M P
#########################################
execute as @s[scores={Blood=0..99}] run effect give @s slowness 1 0 true

#Normal jump between 0..199
execute as @s[scores={Blood=200..399,VampireToggleSJ=1}] run effect give @s jump_boost 1 0 true
execute as @s[scores={Blood=400..599,VampireToggleSJ=1}] run effect give @s jump_boost 1 1 true
execute as @s[scores={Blood=600..799,VampireToggleSJ=1}] run effect give @s jump_boost 1 2 true
execute as @s[scores={Blood=800..   ,VampireToggleSJ=1}] run effect give @s jump_boost 1 3 true


