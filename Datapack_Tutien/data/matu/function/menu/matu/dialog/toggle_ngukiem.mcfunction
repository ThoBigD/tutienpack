execute if entity @s[tag=tahuyetdan_eat,tag=matu_off_ngukiem] run tag @s add _turn_on
execute if entity @s[tag=tahuyetdan_eat,tag=!matu_off_ngukiem] run tag @s add _turn_off

execute if entity @s[tag=_turn_on] run tag @s remove matu_off_ngukiem
execute if entity @s[tag=_turn_on] run tellraw @s ["",{"text":"[Ma Tu - Huyết Ngự Kiếm] ","bold":true,"color":"dark_red"},{"text":"Trạng thái: ","color":"gray"},{"text":"[ĐÃ BẬT]","bold":true,"color":"green"}]
execute if entity @s[tag=_turn_on] run tag @s remove _turn_on

execute if entity @s[tag=_turn_off] run tag @s add matu_off_ngukiem
execute if entity @s[tag=_turn_off] run tellraw @s ["",{"text":"[Ma Tu - Huyết Ngự Kiếm] ","bold":true,"color":"dark_red"},{"text":"Trạng thái: ","color":"gray"},{"text":"[ĐÃ TẮT]","bold":true,"color":"red"}]
execute if entity @s[tag=_turn_off] run tag @s remove _turn_off

execute if entity @s[tag=!tahuyetdan_eat] run tellraw @s ["",{"text":"[Ma Tu] ","bold":true,"color":"dark_red"},{"text":"Bạn chưa nuốt Tà Huyết Phá Chướng Đan! ","color":"yellow"},{"text":"[Không thể kích hoạt]","bold":true,"color":"red"}]

function matu:menu/matu/dialog/open_tier2
scoreboard players reset @s toggle_ngukiem
