# ==================== TICK NGUOI CHOI TRANG BI CO SAU LUNG ====================

# 1. Kiem tra canh gioi: Neu mat canh gioi -> Thao co va hoan tra vat pham
execute as @s[gamemode=!creative,tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run function matu:phap_bao/van_hon_phien/back/unequip

# 2. Khoa vi tri model la co o ngay sau lung nguoi choi
scoreboard players operation #current_owner_uid matu_uid = @s matu_uid
execute at @s rotated ~ 0 as @e[type=item_display,tag=vanhon_back_display] if score @s vanhon_owner_uid = #current_owner_uid matu_uid run tp @s ^ ^0.7 ^-0.35 ~ 0
execute at @s rotated ~ 0 as @e[type=item_display,tag=vanhon_back_display] if score @s matu_owner_uid = #current_owner_uid matu_uid run tp @s ^ ^0.7 ^-0.35 ~ 0

# Hieu ung ma khi & tan hon bay quanh la co sau lung
execute at @s rotated ~ 0 run particle soul ^ ^1.6 ^-0.35 0.05 0.05 0.05 0.01 1
execute at @s rotated ~ 0 run particle dust{color:[0.4,0.0,0.6],scale:1.0} ^ ^1.5 ^-0.35 0.05 0.05 0.05 0.01 1

# 3. Dem nguoc thoi gian hoi tan cong (1 giay / 1 lan moi 1 linh hon)
scoreboard players remove @s[scores={vanhon_attack_cd=1..}] vanhon_attack_cd 1

# 4. Khi san sang va co it nhat 1 linh hon: Phat dong oan hon xuat khieu cong kich
execute if score @s vanhon_attack_cd matches ..0 if score @s vanhon_souls matches 1.. at @s run function matu:phap_bao/van_hon_phien/back/attack

# 5. Dem nguoc thoi gian trang bi 10 giay (200 ticks) -> Het gio tu dong thao va tra item
scoreboard players remove @s vanhon_back_timer 1
execute if score @s vanhon_back_timer matches ..0 run function matu:phap_bao/van_hon_phien/back/unequip
