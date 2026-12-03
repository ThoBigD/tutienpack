# ==================== NOI TAI TANG 6: SAT THAN UY AP ====================

# 1. Tu La Sat Vuc: Phong dai uy ap trong pham vi 8 block, dong bang tinh than doi thu
execute as @e[distance=0.5..8,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker] run effect give @s minecraft:slowness 2 3 true
execute as @e[distance=0.5..8,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker] run effect give @s minecraft:weakness 2 2 true
execute as @e[distance=0.5..8,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker] run effect give @s minecraft:darkness 2 0 true
execute if score @s matu_uyap_timer matches 1..4 as @e[distance=0.5..8,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker] at @s run particle soul ~ ~0.2 ~ 0.15 0.08 0.15 0.01 1

# 2. Am thanh nhip tim Sat Than uy ap cu moi 40 ticks (2 giay)
scoreboard players add @s matu_uyap_timer 1
execute if score @s matu_uyap_timer matches 40.. run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 0.9 1.4
execute if score @s matu_uyap_timer matches 40.. run scoreboard players set @s matu_uyap_timer 0

# 3. Hieu ung sat khi huyet sac quan quanh chan nguoi thi trien
execute if score @s matu_uyap_timer matches 1..4 run particle dust{color:[0.4,0.0,0.0],scale:1.2} ~ ~0.15 ~ 0.3 0.06 0.3 0.01 1

# 4. Ke thua noi tai Ma Giap cua Tang 5
function matu:luyenthe/5_magiap/passive