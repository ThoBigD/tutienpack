execute if entity @s[tag=hoancotdan_eat] run tag @s add matu_off_bocpha
execute if entity @s[tag=hoancotdan_eat] run tellraw @s ["",{"text":"[Ma Tu - Huyết Ma Bộc Phá] ","bold":true,"color":"dark_red"},{"text":"Trạng thái: ","color":"gray"},{"text":"[ĐÃ TẮT]","bold":true,"color":"red"}]
execute if entity @s[tag=!hoancotdan_eat] run tellraw @s ["",{"text":"[Ma Tu] ","bold":true,"color":"dark_red"},{"text":"Chưa mở khóa kỹ năng!","color":"yellow"}]
dialog show @s matu:menu
scoreboard players reset @s bocpha_off
