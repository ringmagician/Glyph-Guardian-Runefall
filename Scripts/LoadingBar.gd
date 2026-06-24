extends Control

var tips = [
	'Start Rune Streaks with 5+ letter words to build bonus damage',
	'Letters are bronze, silver, or gold. Gold glyphs deal the most damage',
	'Buy the X3 Multiplier from the shop to get more coins from each enemy',
	'Use the "Find a word" button if you are unable to make any word using the current grid',
	'Paralyze tiles weaken Inkbound bosses',
	'Reviving your guardian after defeat restores 25% health',
	'You can still shuffle the grid if you are out of free shuffles but you will lose your turn',
	'The cost of Heal Potion and Power Potion increases every time you upgrade them, so buy before upgrading',
	'Play endless mode to climb the archive leaderboard',
	'Most of the Potions get costly as you reach higher level',
	'Upgrade Rune Tiles in the shop to make them even more powerful',
	'Low on coins? You can buy them in the shop or earn some by watching an optional video ad',
	'Try to combine potions and rune tiles in one attack to deal huge damage',
	'Endless mode unlocks at level 10. Play it to get more coins',
	'You can double your coins earned at the end of each level by watching a video ad',
	'You can replay any level to earn more coins',
	'Heal tile and bleed tile will show effect even if the attack gets dodged',
	'Critical Hit and Dodge can turn fights around. Upgrade them to increase your chances',
	'Upgrading your guardian is crucial for winning at higher levels'
]


func _ready():
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	var randomTip = rng.randi_range(0, len(tips)-1)
	$Tip.text = "Tip : " + str(tips[randomTip])
