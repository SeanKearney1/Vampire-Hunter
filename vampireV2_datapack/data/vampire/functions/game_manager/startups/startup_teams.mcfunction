########################################################
# H U M A N   T E A M
########################################################

team add Human {"text": "Human", "color": "#1c98c9"}
team modify Human seeFriendlyInvisibles true
team modify Human color aqua


########################################################
# V A M P I R E   T E A M
########################################################

team add Vampire {"text": "Vampire", "color": "#d31212" }
team modify Vampire seeFriendlyInvisibles true
team modify Vampire collisionRule never
#team modify Vampire prefix {"text": "[Vampire]", "color": "#d31212" }
team modify Vampire color red


########################################################
# G H O S T   T E A M
########################################################
team add Ghost {"text":"[Dead]","color":"#434343"}
team modify Ghost seeFriendlyInvisibles true
team modify Ghost collisionRule never
team modify Ghost prefix {"text":"Dead","color":"#434343"}
team modify Ghost color gray