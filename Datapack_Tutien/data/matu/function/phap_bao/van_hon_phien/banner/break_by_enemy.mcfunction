# ==================== LA CO BI PHA BOI KE DICH ====================

# 1. Am thanh & hieu ung la co bi pha vo tan tanh
playsound minecraft:entity.wither.break_block master @a ~ ~ ~ 1.8 0.8
playsound minecraft:block.glass.break master @a ~ ~ ~ 1.8 0.6
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 1.2 1.4

particle block{block_state:{Name:obsidian}} ~ ~1 ~ 0.5 0.8 0.5 0.1 60
particle soul ~ ~1 ~ 0.5 0.8 0.5 0.05 40
particle dust{color:[0.6,0.0,0.0],scale:2.5} ~ ~1 ~ 0.6 0.8 0.6 0.05 50

# 2. Xac dinh chu so huu va tu dong thu hoi phap bao ve tui do chu nhan
scoreboard players operation #interact_flag_uid matu_uid = @s vanhon_owner_uid
execute unless score #interact_flag_uid matu_uid matches 1.. run scoreboard players operation #interact_flag_uid matu_uid = @s matu_owner_uid
scoreboard players operation #flag_souls_saved matu_math = @s vanhon_souls

tag @a[tag=vanhon_flag_owner] remove vanhon_flag_owner
execute as @a if score @s matu_uid = #interact_flag_uid matu_uid run tag @s add vanhon_flag_owner
execute unless entity @a[tag=vanhon_flag_owner] as @a[distance=..60,limit=1,sort=nearest] run tag @s add vanhon_flag_owner
execute unless entity @a[tag=vanhon_flag_owner] as @p run tag @s add vanhon_flag_owner

# Dong bo lai so hon vao chu nhan va tra vat pham
execute as @a[tag=vanhon_flag_owner] run scoreboard players operation @s vanhon_souls = #flag_souls_saved matu_math
execute as @a[tag=vanhon_flag_owner] run function matu:phap_bao/van_hon_phien/give

# Thong bao tellraw va phat am thanh canh bao cho chu nhan
execute as @a[tag=vanhon_flag_owner] run tellraw @s ["\n",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"CẢNH BÁO NGUY CẤP! ","color":"red","bold":true},{"text":"Vạn Hồn Phiên cắm tại trận địa đã bị kẻ địch tấn công phá hủy! Pháp bảo đã tự động thu hồi nguyên vẹn về túi đồ của bạn.","color":"gold"},"\n"]
execute as @a[tag=vanhon_flag_owner] at @s run playsound minecraft:entity.elder_guardian.curse master @s ~ ~ ~ 1.0 1.5
execute as @a[tag=vanhon_flag_owner] at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1.5 1.2

tag @a[tag=vanhon_flag_owner] remove vanhon_flag_owner

# 3. Tieu bien toan bo cum thuc the la co (tam 6 block de xoa ca text display tren cao)
kill @e[tag=matu_vanhon_banner,distance=..6]
