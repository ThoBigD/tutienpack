# ==================== CAP NHAT TEXT DISPLAY CUA CO ====================

# 1. Lay UID chu nhan cua la co
scoreboard players operation #text_owner_uid matu_uid = @s vanhon_owner_uid
execute unless score #text_owner_uid matu_uid matches 1.. run scoreboard players operation #text_owner_uid matu_uid = @s matu_owner_uid
scoreboard players add #text_owner_uid matu_uid 0

# Neu co chua co UID (co cu hoac chua khoi tao), gan ngay UID cua nguoi choi gan nhat
execute unless score #text_owner_uid matu_uid matches 1.. at @s run scoreboard players operation #text_owner_uid matu_uid = @p matu_uid
execute unless score #text_owner_uid matu_uid matches 1.. at @s run scoreboard players operation @s vanhon_owner_uid = @p matu_uid
execute unless score #text_owner_uid matu_uid matches 1.. at @s run scoreboard players operation @s matu_owner_uid = @p matu_uid

# Dam bao gia tri luon toi thieu la 1000 neu van khong co ai
execute unless score #text_owner_uid matu_uid matches 1.. run scoreboard players set #text_owner_uid matu_uid 1000

# 2. Dam bao diem so hon luon co gia tri hop le (toi thieu la 0, khong duoc null)
scoreboard players add @s vanhon_souls 0

# 3. Luu so hon va UID vao storage matu:vanhon
execute store result storage matu:vanhon souls int 1 run scoreboard players get @s vanhon_souls
execute store result storage matu:vanhon uid int 1 run scoreboard players get #text_owner_uid matu_uid

# 4. Goi Macro render_text voi storage matu:vanhon (truyen truc tiep con so vao macro)
function matu:phap_bao/van_hon_phien/banner/render_text with storage matu:vanhon
