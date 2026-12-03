scoreboard players set @s matu_menu_state 0
execute if entity @s[tag=matu_off_ngukiem] run scoreboard players add @s matu_menu_state 1
execute if entity @s[tag=matu_off_bocpha] run scoreboard players add @s matu_menu_state 2
execute if score @s matu_menu_state matches 0 run dialog show @s matu:tier2_both_0
execute if score @s matu_menu_state matches 1 run dialog show @s matu:tier2_both_1
execute if score @s matu_menu_state matches 2 run dialog show @s matu:tier2_both_2
execute if score @s matu_menu_state matches 3 run dialog show @s matu:tier2_both_3