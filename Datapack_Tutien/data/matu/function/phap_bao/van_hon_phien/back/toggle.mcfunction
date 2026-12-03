# ==================== TRANG BI / THAO VAN HON PHIEN SAU LUNG (PHIM F) ====================

# 1. Neu da trang bi -> Thao xuong va thoat
execute if entity @s[tag=vanhon_back_equipped] run function matu:phap_bao/van_hon_phien/back/unequip
execute if entity @s[tag=vanhon_just_unequipped] run return run tag @s remove vanhon_just_unequipped

# 2. Kiem tra canh gioi: Yeu cau Luyen The Tang 4 tro len (hoac Creative mode)
execute as @s[gamemode=!creative,tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run item replace entity @s weapon.mainhand from entity @s weapon.offhand
execute as @s[gamemode=!creative,tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run item replace entity @s weapon.offhand with minecraft:air
execute as @s[gamemode=!creative,tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run tellraw @s ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"Cần đột phá Luyện Thể Tầng 4 (Huyết Ma) trở lên để khống chế và sử dụng pháp bảo này!","color":"red"}]
execute as @s[gamemode=!creative,tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run return 0

# 3. Neu hop le -> Deo len lung trong 10 giay
tag @s add vanhon_back_equipped
scoreboard players set @s vanhon_back_timer 200

# Tam thoi rut vat pham khoi tay phu va tui do
item replace entity @s weapon.offhand with minecraft:air
item replace entity @s weapon.mainhand with minecraft:air

# Dong bo UID nguoi choi
scoreboard players add #next_uid matu_uid 0
execute unless score #next_uid matu_uid matches 1.. run scoreboard players set #next_uid matu_uid 1000
execute unless score @s matu_uid matches 1.. run scoreboard players add #next_uid matu_uid 1
execute unless score @s matu_uid matches 1.. run scoreboard players operation @s matu_uid = #next_uid matu_uid
scoreboard players operation #current_owner_uid matu_uid = @s matu_uid

# Don dep model cu neu co va trieu hoi model sau lung
execute as @e[type=item_display,tag=vanhon_back_display] if score @s vanhon_owner_uid = #current_owner_uid matu_uid run kill @s
execute as @e[type=item_display,tag=vanhon_back_display] if score @s matu_owner_uid = #current_owner_uid matu_uid run kill @s

execute at @s rotated ~ 0 run summon item_display ^ ^0.7 ^-0.35 {Tags:["vanhon_back_display","vanhon_new_back"],teleport_duration:1,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0.5f,0f],scale:[1.4f,1.4f,1.4f]},item:{id:"minecraft:brush",components:{"minecraft:custom_data":{matu_weapon:"van_hon_phien"},"minecraft:custom_model_data":{strings:["van_hon_phien"]}}}}
execute as @e[type=item_display,tag=vanhon_new_back] run scoreboard players operation @s vanhon_owner_uid = #current_owner_uid matu_uid
execute as @e[type=item_display,tag=vanhon_new_back] run scoreboard players operation @s matu_owner_uid = #current_owner_uid matu_uid
tag @e[type=item_display,tag=vanhon_new_back] remove vanhon_new_back

# Khoi dong bo dem thoi gian hoi tan cong (1s = 20 ticks)
scoreboard players set @s vanhon_attack_cd 20

# Am thanh & hieu ung deo co sau lung
playsound minecraft:item.armor.equip_diamond master @s ~ ~ ~ 1.5 1.0
playsound minecraft:entity.vex.ambient master @s ~ ~ ~ 1.2 1.2
particle soul ~ ~1 ~ 0.3 0.5 0.3 0.05 20

tellraw @s ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"Đã trang bị Vạn Hồn Phiên ra sau lưng trong 10 giây! Tự động hoàn trả về túi đồ khi hết hiệu lực.","color":"light_purple"}]
