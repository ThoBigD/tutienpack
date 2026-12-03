# ==================== NOI TAI TANG 5: MA GIAP HO THE ====================

# 1. Thuy Hoa Bat Dich: Mien nhiem hoan toan sat thuong lua va tho duoi nuoc
effect give @s minecraft:fire_resistance 2 0 true
effect give @s minecraft:water_breathing 2 0 true

# 2. Dao Thuong Bat Nhap: Cu moi 100 ticks (5 giay) hoi phuc lop giap Ma Khi Absorption III (6 tim vang)
scoreboard players add @s matu_magiap_timer 1
execute as @s[scores={matu_magiap_timer=100..}] run effect give @s minecraft:absorption 10 2 true
execute as @s[scores={matu_magiap_timer=100..}] at @s run playsound minecraft:item.armor.equip_netherite master @s ~ ~ ~ 0.8 1.4
execute as @s[scores={matu_magiap_timer=100..}] at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ 0.4 1.8
execute as @s[scores={matu_magiap_timer=100..}] run scoreboard players set @s matu_magiap_timer 0

# 3. Vay Den Ngoai Hoa: Hieu ung bui ma khi den bao quanh than the
execute if score @s matu_magiap_timer matches 1..5 run particle dust{color:[0.08,0.08,0.08],scale:1.0} ~ ~1 ~ 0.2 0.25 0.2 0.005 1

# 4. Ke thua noi tai chua lanh Ma Huyet cua Tang 4
function matu:luyenthe/4_huyetma/passive