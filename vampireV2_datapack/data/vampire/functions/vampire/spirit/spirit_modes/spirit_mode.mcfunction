#################################
# G E N E R A L
#################################
effect give @s invisibility infinite 0 true
effect give @s[scores={SpiritControl=0}] weakness infinite 255 true
effect give @s[scores={SpiritControl=0}] slow_falling infinite 255 true

effect clear @s[scores={SpiritControl=1..}] slow_falling
effect clear @s[scores={SpiritControl=1..}] weakness
effect clear @s glowing
# SpiritMode is not just replaced by Blood
# because it is needed seperatly when it is off: = 0
scoreboard players set @s[scores={Blood=100..199}] SpiritMode 1
scoreboard players set @s[scores={Blood=200..299}] SpiritMode 2
scoreboard players set @s[scores={Blood=300..399}] SpiritMode 3
scoreboard players set @s[scores={Blood=400..499}] SpiritMode 4
scoreboard players set @s[scores={Blood=500..599}] SpiritMode 5
scoreboard players set @s[scores={Blood=600..699}] SpiritMode 6
scoreboard players set @s[scores={Blood=700..799}] SpiritMode 7
scoreboard players set @s[scores={Blood=800..899}] SpiritMode 8
scoreboard players set @s[scores={Blood=900..   }] SpiritMode 9

function vampire:vampire/spirit/spirit_modes/has_victim_died

###############################
# S P I R I T   M O D E   1
###############################
# Looking through your victims eyes, no control.
execute as @e[scores={SpiritIndex=0..}] unless entity @s[scores={VampireClass=-1..}] if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3,SpiritMode=1,SpiritControl=0},limit=1] SpiritIndex run tp @a[team=Vampire,scores={VampireClass=3,SpiritMode=1},limit=1] @s

###############################
# S P I R I T   M O D E   2
###############################
# Free cam, no control.
execute as @e[scores={SpiritIndex=0..}] unless entity @s[scores={VampireClass=-1..}] if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3,SpiritMode=2..,SpiritControl=0},limit=1] SpiritIndex at @s run tp @a[team=Vampire,scores={VampireClass=3,SpiritMode=2..,SpiritControl=0},limit=1] ~ ~ ~

###############################
# S P I R I T   M O D E   3
###############################
# Vampire can now switch victims while in possess mode.

#Goes for mode 3 and beyond.
execute as @e[scores={SpiritIndex=0..}] unless entity @s[scores={VampireClass=-1..}] if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3,SpiritMode=3..,SpiritControl=1},limit=1] SpiritIndex run tp @s @a[team=Vampire,scores={VampireClass=3,SpiritMode=3..,SpiritControl=1},limit=1]


###############################
# S P I R I T   M O D E   4
###############################
# Victim can now be controlled by vampire.

###############################
# S P I R I T   M O D E   5
###############################
# Vampire can now use speed / jump while in possess mode.

# If SpiritMode is below, turn off toggle.
scoreboard players set @s[scores={SpiritMode=..4}] VampireToggleSJ 0
###############################
# S P I R I T   M O D E   6
###############################
# Vampire can now use "Darkness" ability while in possess mode.

###############################
# S P I R I T   M O D E   7
###############################
# Vampire can now use "Your New Home" ability while in possess mode.

###############################
# S P I R I T   M O D E   8
###############################
# Vampire now has extra controls like player inventories and block placing.

###############################
# S P I R I T   M O D E   9
###############################
# Vampire can now teleport themselves to their victim while in possess mode.