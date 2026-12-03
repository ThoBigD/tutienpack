# The marked target must still exist. Read current HP with 0.01 precision.
scoreboard players operation #huyette_current_owner matu_huyette_owner = @s matu_uid
scoreboard players operation #huyette_target_ref matu_huyette_uid = @s matu_huyette_target
execute store result score @s matu_huyette_self_hp run data get entity @s Health 100
scoreboard players set #huyette_target_hp matu_huyette_math 0
execute as @e[scores={matu_huyette_mark_timer=1..},distance=..12] if score @s matu_huyette_uid = #huyette_target_ref matu_huyette_uid run execute store result score #huyette_target_hp matu_huyette_math run data get entity @s Health 100
execute unless score #huyette_target_hp matu_huyette_math matches 1.. run function matu:luyenthe/7_diama/huyet_te/cancel
execute unless entity @s[tag=matu_huyette_active] run return 0
# Transfer in 4-HP chunks (the game instant-heal quantum); never heal beyond the target's transferable HP.
scoreboard players operation #huyette_delta matu_huyette_math = #huyette_target_hp matu_huyette_math
scoreboard players operation #huyette_delta matu_huyette_math -= @s matu_huyette_self_hp
scoreboard players operation #huyette_delta matu_huyette_math /= #fourhundred matu_huyette_math
scoreboard players operation #huyette_delta matu_huyette_math *= #fourhundred matu_huyette_math
execute if score #huyette_delta matu_huyette_math matches 400.. run function matu:luyenthe/7_diama/huyet_te/swap_to_user
execute if score #huyette_delta matu_huyette_math matches ..-400 run function matu:luyenthe/7_diama/huyet_te/swap_to_target
execute unless score #huyette_delta matu_huyette_math matches 400.. unless score #huyette_delta matu_huyette_math matches ..-400 run tellraw @s ["",{"text":"[HUYẾT TẾ] ","color":"dark_red","bold":true},{"text":"Hai bên có lượng máu gần bằng nhau; không đủ chênh lệch để hoán đổi.","color":"gray"}]
tag @s remove matu_huyette_active
scoreboard players set @s matu_huyette_timer 0
scoreboard players set @s matu_huyette_target 0
scoreboard players set @s matu_huyette_cooldown 100
scoreboard players set @s matu_huyette_marked_target 0
effect clear @s minecraft:absorption
playsound minecraft:entity.player.levelup player @a[distance=..12] ~ ~ ~ 0.8 1.4
particle dust{color:[0.9,0.0,0.05],scale:1.6} ~ ~1 ~ 0.3 0.5 0.3 0.01 6
title @s actionbar {"text":"[HUYẾT TẾ] Sinh mệnh đã hoán đổi","color":"dark_red","bold":true}