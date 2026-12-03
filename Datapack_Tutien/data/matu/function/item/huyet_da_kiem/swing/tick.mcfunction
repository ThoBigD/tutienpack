# Frame 0 duoc dat khi spawn. Moi tick doi model tai cho, het frame 7 thi don.
scoreboard players add @s matu_kiem_khi_frame 1
execute if score @s matu_kiem_khi_frame matches 8.. run return run kill @s
execute if score @s matu_kiem_khi_frame matches 1 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_1"]}}}}
execute if score @s matu_kiem_khi_frame matches 2 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_2"]}}}}
execute if score @s matu_kiem_khi_frame matches 3 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_3"]}}}}
execute if score @s matu_kiem_khi_frame matches 3 run function matu:item/huyet_da_kiem/swing/dust
execute if score @s matu_kiem_khi_frame matches 4 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_4"]}}}}
execute if score @s matu_kiem_khi_frame matches 5 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_5"]}}}}
execute if score @s matu_kiem_khi_frame matches 6 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_6"]}}}}
execute if score @s matu_kiem_khi_frame matches 7 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_7"]}}}}
