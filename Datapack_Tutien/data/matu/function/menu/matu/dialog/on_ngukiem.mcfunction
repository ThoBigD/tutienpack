execute if entity @s[tag=tahuyetdan_eat] run tag @s remove matu_off_ngukiem
execute if entity @s[tag=tahuyetdan_eat] run tellraw @s ["",{"text":"[Ma Tu - Huyết Ngự Kiếm] ","bold":true,"color":"dark_red"},{"text":"Trạng thái: ","color":"gray"},{"text":"[ĐÃ BẬT]","bold":true,"color":"green"}]
execute if entity @s[tag=!tahuyetdan_eat] run tellraw @s ["",{"text":"[Ma Tu] ","bold":true,"color":"dark_red"},{"text":"Chưa nuốt Tà Huyết Phá Chướng Đan! ","color":"yellow"},{"text":"[Không thể kích hoạt]","bold":true,"color":"red"}]
dialog show @s matu:menu
scoreboard players reset @s ngukiem_on
