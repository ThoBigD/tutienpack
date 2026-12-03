execute if entity @s[tag=tahuyetdan_eat] run tag @s add matu_off_ngukiem
execute if entity @s[tag=hoancotdan_eat] run tag @s add matu_off_bocpha
execute if entity @s[tag=tahuyetdan_eat] run tag @s add matu_off_hapthu
tellraw @s ["",{"text":"[Ma Tu] ","bold":true,"color":"dark_red"},{"text":"Đã ","color":"gray"},{"text":"[TẮT TẤT CẢ KỸ NĂNG]","bold":true,"color":"red"}]
dialog show @s matu:menu
scoreboard players reset @s matu_all_off
