execute if entity @s[tag=tahuyetdan_eat,tag=hoancotdan_eat] run function matu:menu/matu/dialog/open_tier2_both
execute if entity @s[tag=tahuyetdan_eat,tag=!hoancotdan_eat] run function matu:menu/matu/dialog/open_tier2_ngukiem
execute if entity @s[tag=!tahuyetdan_eat,tag=hoancotdan_eat] run function matu:menu/matu/dialog/open_tier2_bocpha
execute unless entity @s[tag=tahuyetdan_eat] unless entity @s[tag=hoancotdan_eat] run dialog show @s matu:tier_locked