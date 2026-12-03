# ==================== XU LY CHUOT PHAI VAO CO ====================

# 1. Lay UID chu nhan cua la co (doc ca vanhon_owner_uid va matu_owner_uid)
scoreboard players operation #flag_owner_uid matu_uid = @s vanhon_owner_uid
execute unless score #flag_owner_uid matu_uid matches 1.. run scoreboard players operation #flag_owner_uid matu_uid = @s matu_owner_uid

# 2. Tim nguoi choi tuong tac trong pham vi 6 block
tag @p[distance=..6] add vanhon_clicker

# Kiem tra khop UID
execute as @p[tag=vanhon_clicker] if score @s matu_uid matches 1.. if score @s matu_uid = #flag_owner_uid matu_uid run tag @s add vanhon_is_owner

# Che do choi don (Singleplayer) hoac co khong co UID hop le: Nguoi click luon duoc coi la chu nhan
execute if entity @a[limit=1] unless entity @a[limit=2] as @p[tag=vanhon_clicker] run tag @s add vanhon_is_owner
execute unless score #flag_owner_uid matu_uid matches 1.. as @p[tag=vanhon_clicker] run tag @s add vanhon_is_owner

# Neu khong phai chu nhan: Danh dau la nguoi la
execute as @p[tag=vanhon_clicker,tag=!vanhon_is_owner] run tag @s add vanhon_is_stranger

# 3. Neu la chu nhan: Thu hoi
execute if entity @p[tag=vanhon_is_owner] run function matu:phap_bao/van_hon_phien/banner/recall_by_owner

# 4. Neu la nguoi la: Thong bao khong the thu hoi
execute as @p[tag=vanhon_is_stranger] run tellraw @s ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"Đây là Vạn Hồn Phiên của ma tu khác, bạn không thể thu hồi!","color":"red"}]

tag @a[tag=vanhon_clicker] remove vanhon_clicker
tag @a[tag=vanhon_is_owner] remove vanhon_is_owner
tag @a[tag=vanhon_is_stranger] remove vanhon_is_stranger

data remove entity @s interaction
