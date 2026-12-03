# ==================== TICK HE THONG: VAN HON PHIEN ====================

# 0. Xu ly thoi gian cho va khoi tao UID, Objectives
scoreboard players remove @a[scores={vanhon_deploy_cd=1..}] vanhon_deploy_cd 1
execute as @a[tag=vanhon_just_recalled] run scoreboard players set @s rightclick 0
tag @a[tag=vanhon_just_recalled] remove vanhon_just_recalled

# Khoi tao scoreboard objectives phong truong hop chua chay /reload
scoreboard objectives add vanhon_kills totalKillCount "Van Hon: Total Kills"
scoreboard objectives add vanhon_deathtime dummy "Van Hon: Death Time"
scoreboard objectives add vanhon_souls dummy "Van Hon: Souls"
scoreboard objectives add vanhon_back_timer dummy "Van Hon: Back Timer"
scoreboard objectives add vanhon_soul_stack dummy "Van Hon: Soul Stack"
scoreboard objectives add vanhon_pool_size dummy "Van Hon: Pool Size"
scoreboard objectives add vanhon_dist_dmg dummy "Van Hon: Dist DMG"
scoreboard objectives add vanhon_life dummy "Van Hon: Life"
scoreboard objectives add vanhon_attack_cd dummy "Van Hon: Attack CD"
scoreboard objectives add vanhon_target_hp dummy "Van Hon: Target HP"

# Khoi tao UID va diem so hon nguoi choi neu chua co
scoreboard players add #next_uid matu_uid 0
execute unless score #next_uid matu_uid matches 1.. run scoreboard players set #next_uid matu_uid 1000
execute as @a unless score @s matu_uid matches 1.. run scoreboard players add #next_uid matu_uid 1
execute as @a unless score @s matu_uid matches 1.. run scoreboard players operation @s matu_uid = #next_uid matu_uid
execute as @a unless score @s vanhon_souls matches 0.. run scoreboard players set @s vanhon_souls 0

# 1. Tick toan bo la co tren the gioi (thu nap tan hon qua DeathTime va xu ly tuong tac)
function matu:phap_bao/van_hon_phien/banner/tick

# 1.5. Thu nap linh hon khi nguoi choi ha guc sinh linh (Method 1: totalKillCount)
execute as @a[scores={vanhon_kills=1..}] at @s if entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..50] run function matu:phap_bao/van_hon_phien/banner/harvest_from_kill
execute as @a[scores={vanhon_kills=1..},tag=vanhon_back_equipped] at @s unless entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..50] run function matu:phap_bao/van_hon_phien/banner/harvest_from_kill
scoreboard players set @a[scores={vanhon_kills=1..}] vanhon_kills 0

# 2. Nhan dien nguoi choi dang cam Van Hon Phien tren tay chinh (Chi brush Van Hon Phien)
tag @a[tag=vanhon_holding] remove vanhon_holding
execute as @a if items entity @s weapon.mainhand brush[custom_data~{matu_weapon:"van_hon_phien"}] run tag @s add vanhon_holding
execute as @a if items entity @s weapon.mainhand brush[custom_model_data~{strings:["van_hon_phien"]}] run tag @s add vanhon_holding

# Nhan dien nguoi choi co so huu Van Hon Phien trong nguoi
tag @a[tag=vanhon_has_item] remove vanhon_has_item
tag @a[nbt={Inventory:[{components:{"minecraft:custom_data":{matu_weapon:"van_hon_phien"}}}]}] add vanhon_has_item
tag @a[nbt={Inventory:[{components:{"minecraft:custom_data":{matu_weapon:van_hon_phien}}}]}] add vanhon_has_item
tag @a[nbt={Inventory:[{components:{"minecraft:custom_model_data":{strings:["van_hon_phien"]}}}]}] add vanhon_has_item
execute as @a if items entity @s container.* *[custom_data~{matu_weapon:"van_hon_phien"}] run tag @s add vanhon_has_item
execute as @a if items entity @s hotbar.* *[custom_data~{matu_weapon:"van_hon_phien"}] run tag @s add vanhon_has_item
execute as @a if items entity @s inventory.* *[custom_data~{matu_weapon:"van_hon_phien"}] run tag @s add vanhon_has_item
execute as @a if items entity @s weapon.* *[custom_data~{matu_weapon:"van_hon_phien"}] run tag @s add vanhon_has_item
execute as @a if items entity @s container.* *[custom_model_data~{strings:["van_hon_phien"]}] run tag @s add vanhon_has_item
execute as @a if items entity @s hotbar.* *[custom_model_data~{strings:["van_hon_phien"]}] run tag @s add vanhon_has_item
execute as @a if items entity @s inventory.* *[custom_model_data~{strings:["van_hon_phien"]}] run tag @s add vanhon_has_item
execute as @a if items entity @s weapon.* *[custom_model_data~{strings:["van_hon_phien"]}] run tag @s add vanhon_has_item

# 3. Xu ly su kien Chuot Phai (score rightclick tu Mod)
# Neu dang dung gan la co (<= 5 block): Chuot phai la de thu hoi co, khong cam co moi
execute as @a[tag=vanhon_holding,scores={rightclick=1..}] at @s if entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..5] run scoreboard players set @s rightclick 0

# Canh bao neu nguoi choi chua dat Luyen The Tang 4 tro len (va khong phai Creative)
execute as @a[tag=vanhon_holding,scores={rightclick=1..},gamemode=!creative,tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run tellraw @s ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"Cần đột phá Luyện Thể Tầng 4 (Huyết Ma) trở lên để khống chế và sử dụng pháp bảo này!","color":"red"}]
execute as @a[tag=vanhon_holding,scores={rightclick=1..},gamemode=!creative,tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run scoreboard players set @s rightclick 0

# Xu ly cam co danh cho nguoi choi tu Tang 4 tro len hoac Creative mode (khi khong co cooldown)
execute as @a[tag=vanhon_holding,scores={rightclick=1..},gamemode=creative] unless score @s vanhon_deploy_cd matches 1.. at @s run function matu:phap_bao/van_hon_phien/banner/deploy
execute as @a[tag=vanhon_holding,scores={rightclick=1..},tag=luyenthe4] unless score @s vanhon_deploy_cd matches 1.. at @s run function matu:phap_bao/van_hon_phien/banner/deploy
execute as @a[tag=vanhon_holding,scores={rightclick=1..},tag=luyenthe5] unless score @s vanhon_deploy_cd matches 1.. at @s run function matu:phap_bao/van_hon_phien/banner/deploy
execute as @a[tag=vanhon_holding,scores={rightclick=1..},tag=luyenthe6] unless score @s vanhon_deploy_cd matches 1.. at @s run function matu:phap_bao/van_hon_phien/banner/deploy
execute as @a[tag=vanhon_holding,scores={rightclick=1..},tag=luyenthe7] unless score @s vanhon_deploy_cd matches 1.. at @s run function matu:phap_bao/van_hon_phien/banner/deploy
execute as @a[tag=vanhon_holding,scores={rightclick=1..},tag=luyenthe8] unless score @s vanhon_deploy_cd matches 1.. at @s run function matu:phap_bao/van_hon_phien/banner/deploy
execute as @a[tag=vanhon_holding,scores={rightclick=1..},tag=luyenthe9] unless score @s vanhon_deploy_cd matches 1.. at @s run function matu:phap_bao/van_hon_phien/banner/deploy

# Reset score rightclick sau khi da xu ly
scoreboard players set @a[tag=vanhon_holding,scores={rightclick=1..}] rightclick 0

# 4. Bat su kien bam Phim F (doi tay phu) -> Trang bi hoac thao co sau lung
tag @a[tag=vanhon_offhand] remove vanhon_offhand
execute as @a if items entity @s weapon.offhand brush[custom_data~{matu_weapon:"van_hon_phien"}] run tag @s add vanhon_offhand
execute as @a if items entity @s weapon.offhand brush[custom_model_data~{strings:["van_hon_phien"]}] run tag @s add vanhon_offhand

execute as @a[tag=vanhon_offhand] at @s run function matu:phap_bao/van_hon_phien/back/toggle
tag @a[tag=vanhon_offhand] remove vanhon_offhand

# 5. Tick danh cho nhung nguoi choi dang trang bi co sau lung
execute as @a[tag=vanhon_back_equipped] at @s run function matu:phap_bao/van_hon_phien/back/tick

# 6. Xu ly quy dao bay va truy kich cua tat ca thuc the Oan Hon dang hoat dong
execute as @e[type=marker,tag=matu_vanhon_spirit] at @s run function matu:phap_bao/van_hon_phien/spirit/step
