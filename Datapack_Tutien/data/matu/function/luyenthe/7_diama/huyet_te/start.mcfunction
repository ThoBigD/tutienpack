execute if entity @s[tag=matu_huyette_active] run return 0
execute if score @s matu_huyette_cooldown matches 1.. run return 0
execute unless score @s matu_huyette_marked_target matches 1.. run return 0
scoreboard players operation #huyette_current_owner matu_huyette_owner = @s matu_uid
scoreboard players set #huyette_selected_target matu_huyette_uid 0
execute as @e[scores={matu_huyette_mark_timer=1..},distance=..10,sort=nearest] if score @s matu_huyette_owner = #huyette_current_owner matu_huyette_owner run scoreboard players operation #huyette_selected_target matu_huyette_uid = @s matu_huyette_uid
execute if score #huyette_selected_target matu_huyette_uid matches 1.. run scoreboard players operation @s matu_huyette_target = #huyette_selected_target matu_huyette_uid
execute unless score #huyette_selected_target matu_huyette_uid matches 1.. run return 0
scoreboard players set @s matu_huyette_timer 40
tag @s add matu_huyette_active
execute store result score @s matu_huyette_amp run attribute @s minecraft:max_health get 1
scoreboard players operation @s matu_huyette_amp /= #twenty matu_huyette_math
scoreboard players add @s matu_huyette_amp 24
execute store result storage matu:huyette amp int 1 run scoreboard players get @s matu_huyette_amp
function matu:luyenthe/7_diama/huyet_te/give_shield with storage matu:huyette
playsound minecraft:block.beacon.activate player @a[distance=..12] ~ ~ ~ 0.9 0.7
particle dust{color:[0.8,0.0,0.04],scale:1.4} ~ ~1 ~ 0.25 0.45 0.25 0.01 5
title @s title {"text":"HUYẾT TẾ","color":"dark_red","bold":true}
title @s subtitle {"text":"Kết nối sinh mệnh — 2 giây","color":"red"}
tellraw @s ["",{"text":"[HUYẾT TẾ] ","color":"dark_red","bold":true},{"text":"Khiên huyết đang bảo hộ. F đã bắt đầu hoán đổi sinh mệnh.","color":"red"}]