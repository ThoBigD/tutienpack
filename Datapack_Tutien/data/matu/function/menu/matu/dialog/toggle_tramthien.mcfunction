execute unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] run tellraw @s ["",{"text":"[Ma Tu] ","color":"dark_red","bold":true},{"text":"Cần đạt Luyện Thể Tầng 5 để bật/tắt kỹ năng này.","color":"yellow"}]
execute unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] run scoreboard players reset @s toggle_tramthien
execute unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] run return 0
execute if entity @s[tag=matu_off_tramthien] run tag @s add _turn_on
execute unless entity @s[tag=matu_off_tramthien] run tag @s add _turn_off
execute if entity @s[tag=_turn_on] run tag @s remove matu_off_tramthien
execute if entity @s[tag=_turn_on] run tag @s remove _turn_on
execute if entity @s[tag=_turn_off] run tag @s add matu_off_tramthien
execute if entity @s[tag=_turn_off] run tag @s remove _turn_off
execute if entity @s[tag=matu_off_tramthien] run tellraw @s ["",{"text":"[Huyết Nguyệt Trảm Thiên] ","color":"dark_red","bold":true},{"text":"Đã tắt.","color":"red"}]
execute unless entity @s[tag=matu_off_tramthien] run tellraw @s ["",{"text":"[Huyết Nguyệt Trảm Thiên] ","color":"dark_red","bold":true},{"text":"Đã bật.","color":"green"}]
function matu:menu/matu/dialog/show_tier5
scoreboard players reset @s toggle_tramthien