execute if entity @s[tag=tahuyetdan_eat] run tag @s add matu_off_hapthu
execute if entity @s[tag=tahuyetdan_eat] run tellraw @s ["",{"text":"[Ma Tu - Tà Huyết Hấp Thu] ","bold":true,"color":"dark_red"},{"text":"Trạng thái: ","color":"gray"},{"text":"[ĐÃ TẮT]","bold":true,"color":"red"}]
execute if entity @s[tag=!tahuyetdan_eat] run tellraw @s ["",{"text":"[Ma Tu] ","bold":true,"color":"dark_red"},{"text":"Chưa mở khóa kỹ năng!","color":"yellow"}]
dialog show @s matu:menu
scoreboard players reset @s hapthu_off
