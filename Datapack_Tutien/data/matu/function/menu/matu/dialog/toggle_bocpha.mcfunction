execute if entity @s[tag=hoancotdan_eat,tag=matu_off_bocpha] run tag @s add _turn_on
execute if entity @s[tag=hoancotdan_eat,tag=!matu_off_bocpha] run tag @s add _turn_off

execute if entity @s[tag=_turn_on] run tag @s remove matu_off_bocpha
execute if entity @s[tag=_turn_on] run tellraw @s ["",{"text":"[Ma Tu - Huyết Ma Bộc Phá] ","bold":true,"color":"dark_red"},{"text":"Trạng thái: ","color":"gray"},{"text":"[ĐÃ BẬT]","bold":true,"color":"green"}]
execute if entity @s[tag=_turn_on] run tag @s remove _turn_on

execute if entity @s[tag=_turn_off] run tag @s add matu_off_bocpha
execute if entity @s[tag=_turn_off] run tellraw @s ["",{"text":"[Ma Tu - Huyết Ma Bộc Phá] ","bold":true,"color":"dark_red"},{"text":"Trạng thái: ","color":"gray"},{"text":"[ĐÃ TẮT]","bold":true,"color":"red"}]
execute if entity @s[tag=_turn_off] run tag @s remove _turn_off

execute if entity @s[tag=!hoancotdan_eat] run tellraw @s ["",{"text":"[Ma Tu] ","bold":true,"color":"dark_red"},{"text":"Bạn chưa nuốt Hoán Cốt Đoạt Tủy Đan! ","color":"yellow"},{"text":"[Không thể kích hoạt]","bold":true,"color":"red"}]

function matu:menu/matu/dialog/open_tier2
scoreboard players reset @s toggle_bocpha
