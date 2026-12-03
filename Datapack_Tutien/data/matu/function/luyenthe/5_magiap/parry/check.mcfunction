scoreboard players add @s matu_ngukiem_block_cd 0
execute if score @s matu_ngukiem_block_cd matches 1.. run scoreboard players remove @s matu_ngukiem_block_cd 1
execute if score @s matu_ngukiem_block_cd matches 1.. run return 0
execute if entity @s[tag=matu_off_ngukiem] run return 0
execute unless entity @e[type=#matu:projectile_parry,distance=..3] unless entity @e[type=minecraft:item_display,distance=..3,tag=!matu_kiem_khi_slash,tag=!matu_huyetdakiem_swing,tag=!matu_ngukiem_parry_anim] run return 0
# UID dùng chung với slash của Huyết Dạ Kiếm để thu dọn đúng animation khi thu hồi.
execute unless score #next_uid matu_uid matches 1000.. run scoreboard players set #next_uid matu_uid 1000
execute unless score @s matu_uid matches 1.. run scoreboard players add #next_uid matu_uid 1
execute unless score @s matu_uid matches 1.. run scoreboard players operation @s matu_uid = #next_uid matu_uid
scoreboard players operation #current_kiem_khi_owner matu_uid = @s matu_uid
scoreboard players set @s matu_ngukiem_block_cd 40
execute at @s run playsound minecraft:item.shield.block master @a[distance=..8] ~ ~ ~ 0.9 1.3
execute at @s run particle sweep_attack ~ ~1 ~ 0.25 0.25 0.25 0 1
execute as @e[type=#matu:projectile_parry,distance=..3] at @s run function matu:luyenthe/5_magiap/parry/hit
execute as @e[type=minecraft:item_display,distance=..3,tag=!matu_kiem_khi_slash,tag=!matu_huyetdakiem_swing,tag=!matu_ngukiem_parry_anim] at @s run function matu:luyenthe/5_magiap/parry/hit
