# ==================== KÍCH HOẠT SÁT SINH ĐOẠT HUYẾT ====================

# 0. Kích hoạt hiệu ứng Hấp Huyết nếu đang cầm Huyết Dạ Kiếm (Yêu cầu Tầng 5 trở lên)
execute if entity @s[tag=luyenthe5] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/hap_huyet_proc
execute if entity @s[tag=luyenthe6] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/hap_huyet_proc
execute if entity @s[tag=luyenthe7] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/hap_huyet_proc
execute if entity @s[tag=luyenthe8] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/hap_huyet_proc
execute if entity @s[tag=luyenthe9] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/hap_huyet_proc
execute if entity @s[gamemode=creative] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/hap_huyet_proc

# 1. Âm thanh và hiệu ứng bùng nổ Ma Huyết
playsound minecraft:entity.player.attack.crit master @s ~ ~ ~ 1.5 0.7
playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1.8 1.2
particle dust{color:[0.85,0.0,0.0],scale:2.0} ~ ~1 ~ 0.5 0.5 0.5 0.05 40

# 2. Hồi phục khí huyết tức thì và hồi phục ma khí
effect give @s minecraft:instant_health 1 0 true
effect give @s minecraft:regeneration 3 1 true
scoreboard players add @s MaTu_MaKhi 10

# 3. Tích lũy Ma Công nội tại: hấp thụ 1 Ma Công / 1 entity
scoreboard players operation @s matu_macong += @s MaTu_count_kills

# 4. Tích lũy điểm huyết mạch (tối đa 50 điểm)
execute if score @s matu_huyetmach matches ..49 run scoreboard players add @s matu_huyetmach 1

# 5. Khi đạt mốc mới thì xóa modifier cũ để làm mới giá trị
execute if score @s matu_huyetmach matches 10 run attribute @s minecraft:max_health modifier remove matu:hp_hm_bonus
execute if score @s matu_huyetmach matches 10 run attribute @s minecraft:attack_damage modifier remove matu:dmg_hm_bonus
execute if score @s matu_huyetmach matches 10 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 2 1.2
execute if score @s matu_huyetmach matches 10 run title @s subtitle {"text":"Huyết Mạch Tầng 1: +10 Máu, +2 Sát Thương!","color":"gold"}

execute if score @s matu_huyetmach matches 20 run attribute @s minecraft:max_health modifier remove matu:hp_hm_bonus
execute if score @s matu_huyetmach matches 20 run attribute @s minecraft:attack_damage modifier remove matu:dmg_hm_bonus
execute if score @s matu_huyetmach matches 20 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 2 1.2
execute if score @s matu_huyetmach matches 20 run title @s subtitle {"text":"Huyết Mạch Tầng 2: +20 Máu, +4 Sát Thương!","color":"gold"}

execute if score @s matu_huyetmach matches 30 run attribute @s minecraft:max_health modifier remove matu:hp_hm_bonus
execute if score @s matu_huyetmach matches 30 run attribute @s minecraft:attack_damage modifier remove matu:dmg_hm_bonus
execute if score @s matu_huyetmach matches 30 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 2 1.2
execute if score @s matu_huyetmach matches 30 run title @s subtitle {"text":"Huyết Mạch Tầng 3: +30 Máu, +6 Sát Thương!","color":"gold"}

execute if score @s matu_huyetmach matches 40 run attribute @s minecraft:max_health modifier remove matu:hp_hm_bonus
execute if score @s matu_huyetmach matches 40 run attribute @s minecraft:attack_damage modifier remove matu:dmg_hm_bonus
execute if score @s matu_huyetmach matches 40 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 2 1.2
execute if score @s matu_huyetmach matches 40 run title @s subtitle {"text":"Huyết Mạch Tầng 4: +40 Máu, +8 Sát Thương!","color":"gold"}

execute if score @s matu_huyetmach matches 50 run attribute @s minecraft:max_health modifier remove matu:hp_hm_bonus
execute if score @s matu_huyetmach matches 50 run attribute @s minecraft:attack_damage modifier remove matu:dmg_hm_bonus
execute if score @s matu_huyetmach matches 50 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 2 1.4
execute if score @s matu_huyetmach matches 50 run title @s subtitle {"text":"Huyết Mạch Đại Viên Mãn: +50 Máu, +10 Sát Thương!","color":"red","bold":true}

# 6. Thông báo cho người chơi
execute if score @s matu_huyetmach matches ..49 run tellraw @s ["",{"text":"[Sát Sinh Đoạt Huyết] ","color":"dark_red","bold":true},{"text":"Thôn phệ tinh huyết đối phương! Hồi sinh lực, nhận ","color":"red"},{"text":"+10 Ma Khí","color":"dark_purple","bold":true},{"text":", ","color":"gray"},{"text":"+1 Ma Công","color":"dark_red","bold":true},{"text":". Tinh huyết tích lũy: ","color":"gray"},{"score":{"name":"@s","objective":"matu_huyetmach"},"color":"gold","bold":true},{"text":"/50.","color":"gray"}]

execute if score @s matu_huyetmach matches 50.. run tellraw @s ["",{"text":"[Sát Sinh Đoạt Huyết] ","color":"dark_red","bold":true},{"text":"Thôn phệ tinh huyết đối phương! Hồi sinh lực, nhận ","color":"red"},{"text":"+10 Ma Khí","color":"dark_purple","bold":true},{"text":", ","color":"gray"},{"text":"+1 Ma Công","color":"dark_red","bold":true},{"text":". Huyết mạch đã đạt cực hạn tầng 4.","color":"gold"}]

# Thông báo Actionbar nếu không cầm Huyết Dạ Kiếm
execute unless items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run title @s actionbar ["",{"text":"[Sát Sinh Đoạt Huyết] ","color":"dark_red","bold":true},{"text":"+1 Ma Công Nội Tại ","color":"red","bold":true},{"text":"(Tổng: ","color":"gray"},{"score":{"name":"@s","objective":"matu_macong"},"color":"gold","bold":true},{"text":" Điểm)","color":"gray"}]

# 7. Đặt lại bộ đếm kill
scoreboard players set @s MaTu_count_kills 0
