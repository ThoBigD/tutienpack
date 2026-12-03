# ==================== TU DONG THAO CO VA HOAN TRA ITEM KHI GAP SU CO ====================

tag @s remove vanhon_back_equipped
scoreboard players set @s vanhon_back_timer 0
scoreboard players operation #current_owner_uid matu_uid = @s matu_uid
execute as @e[type=item_display,tag=vanhon_back_display] if score @s vanhon_owner_uid = #current_owner_uid matu_uid run kill @s
execute as @e[type=item_display,tag=vanhon_back_display] if score @s matu_owner_uid = #current_owner_uid matu_uid run kill @s
execute unless items entity @s container.* *[custom_data~{matu_weapon:"van_hon_phien"}] unless items entity @s hotbar.* *[custom_data~{matu_weapon:"van_hon_phien"}] unless items entity @s weapon.* *[custom_data~{matu_weapon:"van_hon_phien"}] run function matu:phap_bao/van_hon_phien/give
