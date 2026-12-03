# ==================== CAM VAN HON PHIEN RA DAT ====================

# 0. Kiem tra tren tay chinh phai la brush Van Hon Phien (Tuyet doi khong cam neu cam vu khi khac)
execute unless items entity @s weapon.mainhand brush[custom_data~{matu_weapon:"van_hon_phien"}] run return 0

# Kiem tra thoi gian cho va tranh xung dot khi vua thu hoi co
execute if score @s vanhon_deploy_cd matches 1.. run return 0
execute if entity @s[tag=vanhon_just_recalled] run return 0
execute at @s if entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..5] run return 0

# 1. Cap phat hoac lay UID cua nguoi choi & dam bao co diem so hon (mac dinh 0)
scoreboard players add #next_uid matu_uid 0
execute unless score #next_uid matu_uid matches 1.. run scoreboard players set #next_uid matu_uid 1000
execute unless score @s matu_uid matches 1.. run scoreboard players add #next_uid matu_uid 1
execute unless score @s matu_uid matches 1.. run scoreboard players operation @s matu_uid = #next_uid matu_uid
scoreboard players operation #current_owner_uid matu_uid = @s matu_uid

scoreboard players add @s vanhon_souls 0
scoreboard players operation #current_owner_souls vanhon_souls = @s vanhon_souls

# 2. Kiem tra xem nguoi choi da co la co nao dang cam chua
scoreboard players set #already_deployed vanhon_has_flag 0
execute as @e[type=interaction,tag=vanhon_banner_interaction] if score @s vanhon_owner_uid = #current_owner_uid matu_uid run scoreboard players set #already_deployed vanhon_has_flag 1
execute as @e[type=interaction,tag=vanhon_banner_interaction] if score @s matu_owner_uid = #current_owner_uid matu_uid run scoreboard players set #already_deployed vanhon_has_flag 1
execute if score #already_deployed vanhon_has_flag matches 1 run tellraw @s ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"Bạn đã có 1 lá cờ đang cắm! Hãy thu hồi cờ trước khi cắm tiếp.","color":"red"}]
execute if score #already_deployed vanhon_has_flag matches 1 run return 0

# 2.5. Raycast tim vi tri khoi nguoi choi muon cam co xuong dat (Point A)
kill @e[tag=vanhon_deploy_spot]
scoreboard players set #ray_step vanhon_calc_dist 20
execute at @s anchored eyes positioned ^ ^ ^0.4 run function matu:phap_bao/van_hon_phien/banner/raycast_spot
execute unless entity @e[tag=vanhon_deploy_spot] at @s rotated ~ 0 positioned ^ ^ ^1.5 run function matu:phap_bao/van_hon_phien/banner/check_ground_levels

# 3. Trieu hoi cum thuc the La Co tai dung vi tri tim duoc (Item Display + Text Display + Interaction)
execute at @e[tag=vanhon_deploy_spot,limit=1] run summon item_display ~ ~ ~ {Tags:["matu_vanhon_banner","vanhon_banner_model","vanhon_new_banner"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1.1f,0f],scale:[2.2f,2.2f,2.2f]},item:{id:"minecraft:brush",components:{"minecraft:custom_data":{matu_weapon:"van_hon_phien"},"minecraft:custom_model_data":{strings:["van_hon_phien"]}}}}
execute at @e[tag=vanhon_deploy_spot,limit=1] run summon text_display ~ ~3.4 ~ {Tags:["matu_vanhon_banner","vanhon_banner_text","vanhon_new_banner"],billboard:"center",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.1f,1.1f,1.1f]}}
execute at @e[tag=vanhon_deploy_spot,limit=1] run summon interaction ~ ~ ~ {Tags:["matu_vanhon_banner","vanhon_banner_interaction","vanhon_new_banner"],width:1.2f,height:2.6f,response:true}

tag @s add vanhon_placer

# 3.5. Xoay huong eyes va mat co truc tiep ve phia nguoi dat (pitch = 0 giu co thang dung)
execute as @e[type=item_display,tag=vanhon_new_banner] at @s run tp @s ~ ~ ~ facing entity @p[tag=vanhon_placer] feet
execute as @e[type=item_display,tag=vanhon_new_banner] at @s run tp @s ~ ~ ~ ~ 0
execute as @e[type=interaction,tag=vanhon_new_banner] at @s run tp @s ~ ~ ~ facing entity @p[tag=vanhon_placer] eyes
execute as @e[type=interaction,tag=vanhon_new_banner] at @s run tp @s ~ ~ ~ ~ 0
tag @s remove vanhon_placer
kill @e[tag=vanhon_deploy_spot]

# 4. Dong bo quyen so huu va so hon
execute as @e[tag=vanhon_new_banner] run scoreboard players set @s vanhon_souls 0
execute as @e[tag=vanhon_new_banner] run scoreboard players operation @s vanhon_owner_uid = #current_owner_uid matu_uid
execute as @e[tag=vanhon_new_banner] run scoreboard players operation @s matu_owner_uid = #current_owner_uid matu_uid
execute as @e[tag=vanhon_new_banner] run scoreboard players operation @s vanhon_souls = #current_owner_souls vanhon_souls

# 5. Cap nhat noi dung Text Display ngay khi summon
execute as @e[type=text_display,tag=vanhon_new_banner] run tag @s add vanhon_text_initialized
execute as @e[type=text_display,tag=vanhon_new_banner] run function matu:phap_bao/van_hon_phien/banner/update_text
tag @e[tag=vanhon_new_banner] remove vanhon_new_banner

# 6. Thu hoi vat pham tren tay nguoi choi va thiet lap thoi gian cho
item replace entity @s weapon.mainhand with minecraft:air
scoreboard players set @s rightclick 0
scoreboard players set @s matu_use_brush 0
scoreboard players set @s vanhon_deploy_cd 15

# 7. Am thanh & hieu ung cam co
playsound minecraft:block.anvil.place master @s ~ ~ ~ 1.5 0.7
playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.5 1.2
particle soul ~ ~ ~ 0.5 0.2 0.5 0.05 30
particle dust{color:[0.3,0.0,0.5],scale:2.0} ~ ~ ~ 0.5 0.2 0.5 0.05 40
