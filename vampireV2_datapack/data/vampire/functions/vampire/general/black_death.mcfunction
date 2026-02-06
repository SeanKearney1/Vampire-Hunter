########################################################################################
#    T H E    P L A G U E
########################################################################################
# Scoreboard value symptoms set in: 1,200 - 1 minutes
# Scoreboard value symptoms duration: 12,000 - 1 minecraft day (10 minutes)
# Scoreboard value symptoms finish: 1,200 + 12,000 = 13,200 - 11 minutes

# NOTE: durations are subracted 100 because they last for 5 seconds.
# Lasting for only a second creates flickering for blindess.
# Instant damage lasts for 0 seconds and shows up every 30 seconds.  (0 + 600  : 600) 


########################################################################################
#effect give @s glowing 1
######################
# G E N E R A L
######################
scoreboard players add @s[scores={BlackDeath=..12000}] BlackDeath 1
#logic for cooldown and instant damage.
#Only begins after the silent initial black death duration is over.
scoreboard players remove @s[scores={BlackDeath=1200..,BlackDeathDamageCooldown=1..}] BlackDeathDamageCooldown 1
# Restart cycle again
scoreboard players set @s[scores={BlackDeath=1200..,BlackDeathDamageCooldown=0}] BlackDeathDamageCooldown 200

####################################
# S P R E A D   L O G I C
####################################

# NOTE: the scores of VampireClass and BlackDeath are checked seperately
# because together it checks it as an AND statement, only failing
# when both are true, which is wrong.  Only one should be true
# to make it fail.

# Checks if the black death spreader isn't undead with symptoms.
# (If a mob is showing sympotms they can't spread it, but
# undead mobs do not show symptoms and will instead silently
# spread it for the full 2 day duration.)
execute if entity @s[type=!#vampire:undead,scores={BlackDeath=1..}] as @e[type=#vampire:plague,distance=..2] unless entity @s[gamemode=spectator] unless entity @s[scores={VampireClass=-1..}] unless entity @s[scores={BlackDeath=1..}] unless entity @e[type=armor_stand,tag=scarecrowMedical,distance=..16] run function vampire:vampire/general/new_black_death_victim
# Checks if the black death spreader IS undead, which in that case will
# then spread the black death for the full 10 minutes.
execute if entity @s[type=#vampire:undead,scores={BlackDeath=1..11999}] as @e[type=#vampire:plague,distance=..2] unless entity @s[gamemode=spectator] unless entity @s[scores={VampireClass=-1..}] unless entity @s[scores={BlackDeath=1..}] unless entity @e[type=armor_stand,tag=scarecrowMedical,distance=..16] run function vampire:vampire/general/new_black_death_victim

#####################################
# S Y M P T O M S
#####################################
# Black Death
execute unless entity @a[team=Vampire,scores={VampireClass=1,VampireAbility3Duration=1..}] as @s run function vampire:vampire/general/symptoms_black_death
# Black Death Burning Fever
execute if entity @a[team=Vampire,scores={VampireClass=1,VampireAbility3Duration=1..}] as @s run function vampire:vampire/general/symptoms_black_death_bf
####################################
# B L A C K   D E A T H   O V E R
####################################
scoreboard players set @s[scores={BlackDeath=12001..}] BlackDeath -1