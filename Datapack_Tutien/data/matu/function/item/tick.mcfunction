# ==================== TICK HỆ THỐNG VẬT PHẨM ====================
scoreboard players set @a MaTu_RightClick 0

# 1. Phát hiện khi người chơi chuyển sang cầm Huyết Dạ Kiếm (Select Item)
execute as @a[tag=!matu_holding_huyetdakiem] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/select

# 2. Xóa tag và reset timer khi không còn cầm Huyết Dạ Kiếm trên tay chính
execute as @a[tag=matu_holding_huyetdakiem] unless items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run scoreboard players set @s matu_actionbar_timer 0
execute as @a[tag=matu_holding_huyetdakiem] unless items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run tag @s remove matu_holding_huyetdakiem

# 3. Kiem Khi: cap nhat bo dem hoi chieu rieng tung nguoi choi
execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{matu_weapon:"huyet_da_kiem"}}}}] run scoreboard players add @s matu_kiem_khi_cd 0
scoreboard players remove @a[scores={matu_kiem_khi_cd=1..}] matu_kiem_khi_cd 1
execute as @a[scores={leftclick=1..}] at @s if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:item/huyet_da_kiem/trigger
execute as @a[scores={matu_uid=1..}] at @s rotated as @s run function matu:item/huyet_da_kiem/projectile/tick_owner

# Hieu ung chem mong tu tin hieu hoat anh goc nhin thu nhat cua mod MTUNS.
execute as @e[type=minecraft:item_display,tag=matu_huyetdakiem_swing] at @s run function matu:item/huyet_da_kiem/swing/tick
execute as @a[scores={mtuns_slash=1..3}] at @s rotated as @s if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:item/huyet_da_kiem/swing/on_swing
scoreboard players set @a[scores={mtuns_slash=1..3}] mtuns_slash 0

scoreboard players set @a matu_run 0
# Huyet Ngu Kiem parry slash display animation
execute as @e[type=minecraft:item_display,tag=matu_ngukiem_parry_anim] at @s run function matu:luyenthe/5_magiap/parry/anim_tick
