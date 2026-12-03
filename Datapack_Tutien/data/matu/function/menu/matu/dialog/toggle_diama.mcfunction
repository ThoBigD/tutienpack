execute unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] run tellraw @s ["",{"text":"[Ma Tu] ","color":"dark_red","bold":true},{"text":"Cần đạt Luyện Thể Tầng 7 để bật/tắt Huyết Tế.","color":"yellow"}]
execute unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] run scoreboard players reset @s toggle_diama
execute unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] run return 0
tag @s remove _matu_huyette_turn_on
tag @s remove _matu_huyette_turn_off
execute if entity @s[tag=matu_off_huyette] run tag @s add _matu_huyette_turn_on
execute unless entity @s[tag=matu_off_huyette] run tag @s add _matu_huyette_turn_off
execute if entity @s[tag=_matu_huyette_turn_on] run tag @s remove matu_off_huyette
execute if entity @s[tag=_matu_huyette_turn_off] run tag @s add matu_off_huyette
execute if entity @s[tag=_matu_huyette_turn_on] run tellraw @s ["",{"text":"[Huyết Tế] ","color":"dark_red","bold":true},{"text":"Đã bật.","color":"green"}]
execute if entity @s[tag=_matu_huyette_turn_off] run tellraw @s ["",{"text":"[Huyết Tế] ","color":"dark_red","bold":true},{"text":"Đã tắt.","color":"red"}]
tag @s remove _matu_huyette_turn_on
tag @s remove _matu_huyette_turn_off
scoreboard players reset @s toggle_diama