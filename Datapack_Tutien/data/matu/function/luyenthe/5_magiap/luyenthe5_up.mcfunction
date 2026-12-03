# ==================== DOT PHA LEN LUYEN THE TANG 5: MA GIAP ====================

# 0. Kiem tra dieu kien dot pha
execute unless entity @s[tag=luyenthe4] run tellraw @s ["",{"text":"[Ma Dao] ","color":"dark_red","bold":true},{"text":"Nguoi chua dat canh gioi Luyen The Tang 4 (Huyet Ma) de dot pha Ma Giap!","color":"red"}]
execute unless entity @s[tag=luyenthe4] run return 0
execute if entity @s[scores={MaTu_MaKhi=..499}] run tellraw @s ["",{"text":"[Ma Dao] ","color":"dark_red","bold":true},{"text":"Ma Khi chua dat vien man (500 Ma Khi) de ngoai hoa Ma Giap!","color":"red"}]
execute if entity @s[scores={MaTu_MaKhi=..499}] run return 0

# 1. Chuyen doi canh gioi
tag @s remove luyenthe0
tag @s remove luyenthe1
tag @s remove luyenthe2
tag @s remove luyenthe3
tag @s remove luyenthe4
tag @s add luyenthe5

# 2. Xoa modifier cua Tang 4
attribute @s minecraft:max_health modifier remove matu:hp_tang4
attribute @s minecraft:attack_damage modifier remove matu:dmg_tang4
attribute @s armor modifier remove matu:armor_tang4
attribute @s armor_toughness modifier remove matu:toughness_tang4
attribute @s knockback_resistance modifier remove matu:kb_tang4

# 3. Dat moc Ma Khi dau Tang 5
scoreboard players set @s MaTu_MaKhi 500

# 4. Am thanh dot pha
execute at @s run playsound minecraft:item.armor.equip_netherite master @a[distance=..10] ~ ~ ~ 2 0.8
execute at @s run playsound minecraft:entity.lightning_bolt.thunder master @a[distance=..10] ~ ~ ~ 2 0.7
execute at @s run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 2 0.6
execute at @s run playsound minecraft:entity.warden.emerge master @a[distance=..10] ~ ~ ~ 2 0.8

execute at @s run particle explosion_emitter ~ ~1 ~ 0 0 0 0 1
execute at @s run particle dust{color:[0.05,0.05,0.05],scale:2.6} ~ ~1 ~ 0.7 0.8 0.7 0.06 12
execute at @s run particle dust{color:[0.4,0.0,0.5],scale:2.0} ~ ~1 ~ 0.6 0.6 0.6 0.03 6
execute at @s run particle soul ~ ~1.5 ~ 0.5 0.7 0.5 0.06 4

# 5. Thong bao hien thi
title @s title {"text":"Ma Giap Ho Than!","color":"dark_purple","bold":true}
title @s subtitle {"text":"Vay den ngoai hoa! Dot pha Luyen The Tang 5!","color":"light_purple"}
tellraw @s ["\n",{"text":"[DOT PHA THANH CONG] ","color":"dark_purple","bold":true},{"text":"Ma khi ngoai hoa thanh lop giap vo hinh bao boc co the! Nhuc than dat canh gioi ","color":"light_purple"},{"text":"Luyen The Tang 5 - Ma Giap","color":"dark_purple","bold":true},{"text":". Dao thuong bat nhap, thuy hoa bat dich! Gioi han Ma Khi nang len 800.","color":"light_purple"},"\n"]
