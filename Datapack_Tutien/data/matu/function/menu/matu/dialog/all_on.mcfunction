tag @s remove matu_off_ngukiem
tag @s remove matu_off_bocpha
tag @s remove matu_off_hapthu
tellraw @s ["",{"text":"[Ma Tu] ","bold":true,"color":"dark_red"},{"text":"Đã ","color":"gray"},{"text":"[BẬT TẤT CẢ KỸ NĂNG]","bold":true,"color":"green"}]
dialog show @s matu:menu
scoreboard players reset @s matu_all_on
