# ==================== DOT PHA LEN LUYEN THE TANG 6: SAT THAN ====================

# 0. Kiem tra dieu kien dot pha
execute unless entity @s[tag=luyenthe5] run tellraw @s ["",{"text":"[Ma Dao] ","color":"dark_red","bold":true},{"text":"Nguoi chua dat canh gioi Luyen The Tang 5 (Ma Giap) de dot pha Sat Than!","color":"red"}]
execute unless entity @s[tag=luyenthe5] run return 0

execute if entity @s[scores={MaTu_MaKhi=..799}] run tellraw @s ["",{"text":"[Ma Dao] ","color":"dark_red","bold":true},{"text":"Ma Khi chua dat vien man (800 Ma Khi) de dung hop sat khi chien truong!","color":"red"}]
execute if entity @s[scores={MaTu_MaKhi=..799}] run return 0

# 1. Chuyen doi canh gioi
tag @s remove luyenthe0
tag @s remove luyenthe1
tag @s remove luyenthe2
tag @s remove luyenthe3
tag @s remove luyenthe4
tag @s remove luyenthe5
tag @s add luyenthe6

# 2. Xoa bo modifier thuoc tinh cua tang cu
attribute @s minecraft:max_health modifier remove matu:hp_tang5
attribute @s minecraft:attack_damage modifier remove matu:dmg_tang5
attribute @s armor modifier remove matu:armor_tang5
attribute @s armor_toughness modifier remove matu:toughness_tang5
attribute @s knockback_resistance modifier remove matu:kb_tang5

# 3. Dat moc Ma Khi khoi dau tang 6
scoreboard players set @s MaTu_MaKhi 800

# 4. Am thanh va hieu ung bung no Sat Than nghe thay trong pham vi 10 block
execute at @s run playsound minecraft:entity.warden.roar master @a[distance=..10] ~ ~ ~ 2 0.8
execute at @s run playsound minecraft:entity.lightning_bolt.thunder master @a[distance=..10] ~ ~ ~ 2 0.7
execute at @s run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 2 0.6
execute at @s run playsound minecraft:entity.wither.spawn master @a[distance=..10] ~ ~ ~ 2 0.7

execute at @s run particle explosion_emitter ~ ~1 ~ 0 0 0 0 1
execute at @s run particle dust{color:[0.45,0.0,0.0],scale:3.2} ~ ~1 ~ 1.0 1.0 1.0 0.06 60
execute at @s run particle dust{color:[0.1,0.0,0.0],scale:2.5} ~ ~1 ~ 0.9 0.9 0.9 0.03 30
execute at @s run particle soul ~ ~1.5 ~ 0.7 1.0 0.7 0.05 20

# 5. Thong bao hien thi
title @s title {"text":"Sat Than Giang The!","color":"dark_red","bold":true}
title @s subtitle {"text":"Dung hop sat khi! Dot pha Luyen The Tang 6!","color":"red"}
tellraw @s ["\n",{"text":"[DOT PHA THANH CONG] ","color":"dark_red","bold":true},{"text":"Dung hop sat khi chien truong vao nhuc than! Nhuc than dat canh gioi ","color":"red"},{"text":"Luyen The Tang 6 - Sat Than","color":"dark_red","bold":true},{"text":". Khai mo Tu La Sat Vuc, phong dai uy ap dong bang tinh than doi thu! Gioi han Ma Khi nang len 1200.","color":"red"},"\n"]
