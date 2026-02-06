########################################################################################
#    T H E    P L A G U E
########################################################################################
# Scoreboard value symptoms set in: 6,000 - 5 minutes
# Scoreboard value symptoms duration: 48,000 - 2 minecraft days & nights (40 minutes)
# Scoreboard value symptoms finish: 6,000 + 48,000 = 54,000 - 45 minutes

# NOTE: durations are subracted 100 because they last for 5 seconds.
# Lasting for only a second creates flickering for blindess.
# Blindess lasts for 15 seconds and shows up every 2 minutes.  (200 + 100  : 2,400) 
# Poison lasts for 60 seconds and shows up every 5 minutes.    (1,100 + 100: 6,000)


########################################################################################
#effect give @s glowing 1
######################
# G E N E R A L
######################
scoreboard players add @s[scores={Plague=..54000}] Plague 1
#logic for cooldown and blindess/poison.
#Only begins after the silent initial plague duration is over.
scoreboard players remove @s[scores={Plague=6000..,PlagueBlindessCooldown=1..}] PlagueBlindessCooldown 1
scoreboard players remove @s[scores={Plague=6000..,PlaguePoisonCooldown=1..}] PlaguePoisonCooldown 1
# Restart cycle again
scoreboard players set @s[scores={Plague=6000..,PlagueBlindessCooldown=0}] PlagueBlindessCooldown 2700
scoreboard players set @s[scores={Plague=6000..,PlaguePoisonCooldown=0}] PlaguePoisonCooldown 7200

####################################
# S P R E A D   L O G I C
####################################

# NOTE: the scores of VampireClass and Plague are checked seperately
# because together it checks it as an AND statement, only failing
# when both are true, which is wrong.  Only one should be true
# to make it fail.

# Checks if the plague spreader isn't undead with symptoms.
# (If a mob is showing sympotms they can't spread it, but
# undead mobs do not show symptoms and will instead silently
# spread it for the full 2 day duration.)
execute if entity @s[type=!#vampire:undead,scores={Plague=1..5999}] as @e[type=#vampire:plague,distance=..2] unless entity @s[gamemode=spectator] unless entity @s[scores={VampireClass=-1..}] unless entity @s[scores={Plague=1..}] unless entity @e[type=armor_stand,tag=scarecrowMedical,distance=..16] run function vampire:vampire/general/new_plague_victim
# Checks if the plague spreader IS undead, which in that case will
# then spread the plague for the full 2 days.
execute if entity @s[type=#vampire:undead,scores={Plague=1..53999}] as @e[type=#vampire:plague,distance=..2] unless entity @s[gamemode=spectator] unless entity @s[scores={VampireClass=-1..}] unless entity @s[scores={Plague=1..}] unless entity @e[type=armor_stand,tag=scarecrowMedical,distance=..16] run function vampire:vampire/general/new_plague_victim

#####################################
# S Y M P T O M S
#####################################
# Normal Plague
execute unless entity @a[team=Vampire,scores={VampireClass=1,VampireAbility3Duration=1..}] as @s run function vampire:vampire/general/symptoms_plague
# Burning Fever
execute if entity @a[team=Vampire,scores={VampireClass=1,VampireAbility3Duration=1..}] as @s run function vampire:vampire/general/symptoms_plague_bf

####################################
# P L A G U E   O V E R
####################################
scoreboard players set @s[scores={Plague=54001..}] Plague -1