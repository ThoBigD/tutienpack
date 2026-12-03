execute at @s facing entity @p[tag=MaTu,distance=..4] eyes run tp @s ^ ^ ^0.45
scoreboard players add @s matu_ngukiem_anim 1
execute if score @s matu_ngukiem_anim matches 1 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_1"]}}}}
execute if score @s matu_ngukiem_anim matches 2 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_2"]}}}}
execute if score @s matu_ngukiem_anim matches 3 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_3"]}}}}
execute if score @s matu_ngukiem_anim matches 4 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_4"]}}}}
execute if score @s matu_ngukiem_anim matches 5 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_5"]}}}}
execute if score @s matu_ngukiem_anim matches 6 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_6"]}}}}
execute if score @s matu_ngukiem_anim matches 7 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_7"]}}}}
execute if score @s matu_ngukiem_anim matches 8.. run kill @s
