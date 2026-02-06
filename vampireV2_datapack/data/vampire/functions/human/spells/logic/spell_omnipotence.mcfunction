# execute if entity @s[type=item]
# If this does not check that caller is the bat blood,
# it will run again and again while the spell is active
# causing all players to be given this effect or run clear cauldron.
execute if entity @s[type=item] at @s if entity @a[team=Human,scores={OmnipotentSpellDuration=0},sort=nearest,limit=1] run function vampire:human/spells/recipes/clear_cauldron

# Set duration
execute if entity @s[type=item] at @s run scoreboard players set @a[team=Human,scores={OmnipotentSpellDuration=0},sort=nearest,limit=1] OmnipotentSpellDuration 400




# Set statue coords
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] store result storage vampire:omnipotent_temp X int 10 run data get entity @s Pos[0]
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] store result storage vampire:omnipotent_temp Y int 10 run data get entity @s Pos[1]
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] store result storage vampire:omnipotent_temp Z int 10 run data get entity @s Pos[2]
# Save it to an "personal" storage.
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] store result score @s OmnipotentSpellX run data get storage vampire:omnipotent_temp X
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] store result score @s OmnipotentSpellY run data get storage vampire:omnipotent_temp Y
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] store result score @s OmnipotentSpellZ run data get storage vampire:omnipotent_temp Z



# tag player to identify
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] run tag @s add Omnipotent
# tag random vampire
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] run tag @a[team=Vampire,sort=random,limit=1] add Omnipotent



#Make statue
execute at @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] run summon armor_stand ~ ~ ~ {CustomName:'[{"text":"Omnipotent Statue","color":"#999933"}]',Tags:["OmnipotentStatue","scarecrowItem"],Pose:{Head:[37f,0f,0f],LeftArm:[354f,0f,350f],RightArm:[6f,0f,12f],LeftLeg:[360f,253f,2f],RightLeg:[6f,336f,0f]},ShowArms:1b,DisabledSlots:4144959,ArmorItems:[{id:leather_boots,tag:{Tags:["scarecrowItem"],display:{color:10329495}},Count:1},{id:leather_leggings,tag:{Tags:["scarecrowItem"],display:{color:10329495}},Count:1},{id:leather_chestplate,tag:{Tags:["scarecrowItem"],display:{color:10329495}},Count:1},{}]}
#execute at @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] run scoreboard players operation @e[type=armor_stand,tag=OmnipotentStatue] SpiritStatueIndex = @s SpiritIndex
execute at @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] run tp @e[type=armor_stand,tag=OmnipotentStatue,sort=nearest,limit=1] @a[team=Human,tag=Omnipotent,sort=nearest,limit=1] 
#Make statue head
execute at @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] run summon sniffer ~ -80 ~
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] run loot replace entity @e[type=minecraft:armor_stand,tag=OmnipotentStatue,sort=nearest,limit=1] armor.head kill @e[type=sniffer,limit=1]








#During spell
gamemode spectator @a[team=Human,tag=Omnipotent,gamemode=!spectator] 
execute as @a[team=Human,tag=Omnipotent] run spectate @a[team=Vampire,tag=Omnipotent,limit=1] @s
#execute as @a[team=Human,tag=Omnipotent] run tp @s @a[team=Vampire,tag=Omnipotent,limit=1]
#effect give @a[team=Human,tag=Omnipotent] darkness infinite 1 true





#Pre Ending Logic
execute as @a[team=Human,scores={OmnipotentSpellDuration=20},tag=Omnipotent,limit=1] store result storage vampire:omnipotent_temp X int 0.1 run scoreboard players get @s OmnipotentSpellX
execute as @a[team=Human,scores={OmnipotentSpellDuration=20},tag=Omnipotent,limit=1] store result storage vampire:omnipotent_temp Y int 0.1 run scoreboard players get @s OmnipotentSpellY
execute as @a[team=Human,scores={OmnipotentSpellDuration=20},tag=Omnipotent,limit=1] store result storage vampire:omnipotent_temp Z int 0.1 run scoreboard players get @s OmnipotentSpellZ
execute as @a[team=Human,scores={OmnipotentSpellDuration=20},tag=Omnipotent,limit=1] run function vampire:macros/macro_forceload_add with storage vampire:omnipotent_temp



#Ending logic
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] store result storage vampire:omnipotent_temp X int 0.1 run scoreboard players get @s OmnipotentSpellX
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] store result storage vampire:omnipotent_temp Y int 0.1 run scoreboard players get @s OmnipotentSpellY
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] store result storage vampire:omnipotent_temp Z int 0.1 run scoreboard players get @s OmnipotentSpellZ
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] run function vampire:macros/macro_tp_selector_s with storage vampire:omnipotent_temp
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] run effect clear @s darkness
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] run gamemode survival @s
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] run tp @s @e[type=armor_stand,tag=OmnipotentStatue,sort=nearest,limit=1]
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] run kill @e[type=minecraft:armor_stand,tag=OmnipotentStatue,sort=nearest,limit=1]
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] run tag @a remove Omnipotent
execute as @a[team=Human,scores={OmnipotentSpellDuration=1},tag=Omnipotent,limit=1] run function vampire:macros/macro_forceload_remove with storage vampire:omnipotent_temp

# double load first tick.
execute as @a[team=Human,scores={OmnipotentSpellDuration=400},sort=nearest,limit=1] run scoreboard players remove @s OmnipotentSpellDuration 1
