# ==================== XU LY TAN CONG VAO CO ====================

# 1. Lay UID chu nhan cua la co
scoreboard players operation #flag_owner_uid matu_uid = @s vanhon_owner_uid
execute unless score #flag_owner_uid matu_uid matches 1.. run scoreboard players operation #flag_owner_uid matu_uid = @s matu_owner_uid
tag @p[distance=..6] add vanhon_attacker

# Kiem tra khop UID
execute as @p[tag=vanhon_attacker] if score @s matu_uid matches 1.. if score @s matu_uid = #flag_owner_uid matu_uid run tag @s add vanhon_atk_owner

# Che do choi don hoac co khong co UID: Luon la chu nhan (thu hoi an toan khi chu nhan danh vao co)
execute if entity @a[limit=1] unless entity @a[limit=2] as @p[tag=vanhon_attacker] run tag @s add vanhon_atk_owner
execute unless score #flag_owner_uid matu_uid matches 1.. as @p[tag=vanhon_attacker] run tag @s add vanhon_atk_owner

# Neu khong phai chu nhan: La ke dich pha co
execute as @p[tag=vanhon_attacker,tag=!vanhon_atk_owner] run tag @s add vanhon_atk_enemy

# 2. Neu chu nhan tu danh vao co cua minh: Thu hoi an toan
execute if entity @p[tag=vanhon_atk_owner] run function matu:phap_bao/van_hon_phien/banner/recall_by_owner

# 3. Neu ke dich danh pha co: Kich hoat no tung va hoan tra ve chu nhan kem canh bao
execute if entity @p[tag=vanhon_atk_enemy] run function matu:phap_bao/van_hon_phien/banner/break_by_enemy

tag @a[tag=vanhon_attacker] remove vanhon_attacker
tag @a[tag=vanhon_atk_owner] remove vanhon_atk_owner
tag @a[tag=vanhon_atk_enemy] remove vanhon_atk_enemy

data remove entity @s attack
