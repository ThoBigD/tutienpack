execute if score @s matu_kiem_khi_frame matches 8.. run return run kill @s

execute at @s run particle dust{color:[1.0,0.0,0.0],scale:1} ~ ~ ~ 0 1 0 0 5

# Luu thong tin projectile vao fake player de dung an toan trong cac execute con.
scoreboard players operation #current_kiem_khi_id matu_kiem_khi_id = @s matu_kiem_khi_id
scoreboard players operation #current_kiem_khi_owner matu_uid = @s matu_sword_id
scoreboard players operation #current_kiem_khi_damage matu_kiem_khi_dmg = @s matu_kiem_khi_dmg

# Chuyen art tu model slash_thick1 den slash_thick8 theo frame 0..7.
execute if score @s matu_kiem_khi_frame matches 0 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_0"]}}}}
execute if score @s matu_kiem_khi_frame matches 1 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_1"]}}}}
execute if score @s matu_kiem_khi_frame matches 2 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_2"]}}}}
execute if score @s matu_kiem_khi_frame matches 3 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_3"]}}}}
execute if score @s matu_kiem_khi_frame matches 4 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_4"]}}}}
execute if score @s matu_kiem_khi_frame matches 5 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_5"]}}}}
execute if score @s matu_kiem_khi_frame matches 6 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_6"]}}}}
execute if score @s matu_kiem_khi_frame matches 7 run data merge entity @s {item:{components:{"minecraft:custom_model_data":{strings:["huyet_da_kiem_slash_7"]}}}}

# Gay sat thuong cho mob nam gan mat phang slash; bo qua player va entity vat pham.
execute at @s unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:void_air run kill @s
execute unless entity @s[type=item_display,tag=matu_kiem_khi_slash] run return 0
execute at @s as @e[type=!player,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!text_display,type=!interaction,type=!marker,distance=..1.8] at @s run function matu:item/huyet_da_kiem/hit
execute at @s run function matu:item/huyet_da_kiem/projectile/clear_obstacles

# Projectile tien theo huong da khoa luc cast, moi tick 2 block; 8 tick het 8 model.
execute unless score @s matu_kiem_khi_frame matches 7 at @s run tp @s ^ ^ ^2
scoreboard players add @s matu_kiem_khi_frame 1
