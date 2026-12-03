# ==================== THAO VAN HON PHIEN KHOI LUNG VA HOAN TRA ITEM ====================

tag @s remove vanhon_back_equipped
tag @s add vanhon_just_unequipped
scoreboard players set @s vanhon_back_timer 0

# Xoa thuc the item display sau lung
scoreboard players operation #current_owner_uid matu_uid = @s matu_uid
execute as @e[type=item_display,tag=vanhon_back_display] if score @s vanhon_owner_uid = #current_owner_uid matu_uid run kill @s
execute as @e[type=item_display,tag=vanhon_back_display] if score @s matu_owner_uid = #current_owner_uid matu_uid run kill @s

# Hoan tra Van Hon Phien vao tui do nguoi choi neu chua co trong nguoi
execute unless items entity @s container.* *[custom_data~{matu_weapon:"van_hon_phien"}] unless items entity @s hotbar.* *[custom_data~{matu_weapon:"van_hon_phien"}] unless items entity @s weapon.* *[custom_data~{matu_weapon:"van_hon_phien"}] run function matu:phap_bao/van_hon_phien/give

# Am thanh & thong bao het hieu luc
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1.5 1.0
playsound minecraft:item.armor.equip_generic master @s ~ ~ ~ 1.5 1.0
tellraw @s ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"Hiệu lực trang bị sau lưng đã kết thúc! Pháp bảo đã tự động hoàn trả về túi đồ.","color":"gold"}]
