# Duration: 20 Seconds.
execute as @s if entity @a[team=Human,scores={SpiritIndex=0..},distance=0] run scoreboard players set @s[scores={VampireSpiritAbility2Duration=0}] VampireSpiritAbility2Duration 400

execute as @s unless entity @a[team=Human,scores={SpiritIndex=0..},distance=0] run tellraw @s [{"text":"[Server] "},{"text":"Entity must be human!!!","color":"red"}]

execute as @s[scores={VampireSpiritAbility2Duration=400}] at @s run function vampire:vampire/spirit/spirit_modes/inventory_spirit_overide

execute as @s[scores={VampireSpiritAbility2Duration=..399}] at @s run function vampire:vampire/spirit/spirit_modes/inventory_victim_overide

scoreboard players remove @s[scores={VampireSpiritAbility2Duration=1..}] VampireSpiritAbility2Duration 1

execute as @s[scores={VampireSpiritAbility2Duration=0}] if entity @a[team=Human,scores={SpiritIndex=0..},distance=0] run clear @s
