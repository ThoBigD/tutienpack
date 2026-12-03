# ==================== CHU NHAN THU HOI LA CO ====================

# 1. Dong bo lai so hon tu la co vao chu nhan
scoreboard players operation #interact_flag_uid matu_uid = @s vanhon_owner_uid
execute unless score #interact_flag_uid matu_uid matches 1.. run scoreboard players operation #interact_flag_uid matu_uid = @s matu_owner_uid
scoreboard players operation #flag_souls_saved matu_math = @s vanhon_souls

tag @a[tag=vanhon_flag_owner] remove vanhon_flag_owner
execute as @a if score @s matu_uid = #interact_flag_uid matu_uid run tag @s add vanhon_flag_owner

# Neu khong tim thay owner theo UID: Lay ngay nguoi choi gan nhat trong 6 block hoac bat ky nguoi choi nao gan nhat
execute unless entity @a[tag=vanhon_flag_owner] as @p[distance=..6] run tag @s add vanhon_flag_owner
execute unless entity @a[tag=vanhon_flag_owner] as @p run tag @s add vanhon_flag_owner

execute as @a[tag=vanhon_flag_owner] run scoreboard players operation @s vanhon_souls = #flag_souls_saved matu_math
execute as @a[tag=vanhon_flag_owner] run function matu:phap_bao/van_hon_phien/give

# 2. Reset triet de rightclick va dat thoi gian cho de tranh tu dong cam lai ngay lap tuc
execute as @a[tag=vanhon_flag_owner] run scoreboard players set @s rightclick 0
execute as @a[tag=vanhon_flag_owner] run scoreboard players set @s vanhon_deploy_cd 15
execute as @a[tag=vanhon_flag_owner] run tag @s add vanhon_just_recalled

# 3. Am thanh & hieu ung thu hoi
execute as @a[tag=vanhon_flag_owner] at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1.5 1.0
execute as @a[tag=vanhon_flag_owner] at @s run playsound minecraft:block.respawn_anchor.deplete master @s ~ ~ ~ 1.2 1.5
execute as @a[tag=vanhon_flag_owner] run tellraw @s ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"Đã thu hồi Vạn Hồn Phiên vào túi đồ. Tàn hồn hiện tại: ","color":"light_purple"},{"score":{"name":"@s","objective":"vanhon_souls"},"color":"aqua","bold":true}]

tag @a[tag=vanhon_flag_owner] remove vanhon_flag_owner

# 4. Xoa cum thuc the la co (tam 6 block de xoa ca text display tren cao)
kill @e[tag=matu_vanhon_banner,distance=..6]
