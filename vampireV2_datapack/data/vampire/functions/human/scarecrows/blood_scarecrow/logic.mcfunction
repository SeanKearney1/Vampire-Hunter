execute unless entity @s[scores={ScarecrowBloodCooldown=0..}] run scoreboard players set @s ScarecrowBloodCooldown 20
scoreboard players remove @s[scores={ScarecrowBloodCooldown=1..}] ScarecrowBloodCooldown 1
execute at @s[scores={ScarecrowBloodCooldown=0}] as @a[team=Vampire,scores={Blood=1..},distance=..64] run summon item ^ ^ ^1 {Item:{id:"minecraft:red_dye",Count:1b,tag:{Tags:batBlood,display:{Name:'{"italic":true,"color":"light_purple","text":"Bat Blood"}'}}}}
execute at @s[scores={ScarecrowBloodCooldown=0}] as @a[team=Vampire,scores={Blood=1..},distance=..64] run scoreboard players remove @s Blood 1
scoreboard players set @s[scores={ScarecrowBloodCooldown=0}] ScarecrowBloodCooldown 20