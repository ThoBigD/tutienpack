execute if entity @s[tag=hoancotdan_eat] run tag @s remove matu_off_bocpha
execute if entity @s[tag=hoancotdan_eat] run tellraw @s ["",{"text":"[Ma Tu - Huyết Ma Bộc Phá] ","bold":true,"color":"dark_red"},{"text":"Trạng thái: ","color":"gray"},{"text":"[ĐÃ BẬT]","bold":true,"color":"green"}]
execute if entity @s[tag=!hoancotdan_eat] run tellraw @s ["",{"text":"[Ma Tu] ","bold":true,"color":"dark_red"},{"text":"Chưa nuốt Hoán Cốt Đoạt Tủy Đan! ","color":"yellow"},{"text":"[Không thể kích hoạt]","bold":true,"color":"red"}]
dialog show @s matu:menu
scoreboard players reset @s bocpha_on
