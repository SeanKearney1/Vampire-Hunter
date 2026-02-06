##############################
# D A R K N E S S
##############################
# Effect gets shorter the closer
# the humans are to the vampire.

# Cooldown: 20 Minutes
scoreboard players set @s VampireAbility2Cooldown 24000

execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=..16] darkness 8
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=17..32] darkness 10
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=33..48] darkness 12
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=49..64] darkness 14
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=65..80] darkness 16
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=81..96] darkness 18
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=97..112] darkness 20
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=113..128] darkness 22
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=129..144] darkness 24
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=145..160] darkness 26
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=161..176] darkness 28
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=177..192] darkness 30
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=193..208] darkness 32
# Falloff
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=209..224] darkness 24
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=225..240] darkness 16
execute at @s run effect give @a[team=!Vampire,team=!Ghost,distance=241..256] darkness 8