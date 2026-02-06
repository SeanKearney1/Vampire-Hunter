execute if entity @s[nbt={active_effects:[{id:"minecraft:invisibility",amplifier:5b}]}] run team join Vampire @s
execute if entity @s[nbt={active_effects:[{id:"minecraft:invisibility",amplifier:5b}]}] as @s run function vampire:game_manager/startups/init_vampire_scoreboards
execute if entity @s[nbt={active_effects:[{id:"minecraft:invisibility",amplifier:5b}]}] run effect clear @s
scoreboard players set @s Plague 0
scoreboard players set @s HumanDrinkPotion 0
