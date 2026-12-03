# ==================== TRIEU HOI THUC THE OAN HON ====================

# Kiem tra neu chua co spawn_params thi dat mac dinh
scoreboard players set #has_spawn_param matu_math 0
execute if data storage matu:vanhon spawn_params.item run scoreboard players set #has_spawn_param matu_math 1
execute if score #has_spawn_param matu_math matches 0 run data modify storage matu:vanhon spawn_params set value {type:"zombie",name:"Zombie",item:{id:"minecraft:zombie_head"},dist_dmg:2}

# Chuyen tiep toi macro summon_macro
function matu:phap_bao/van_hon_phien/spirit/summon_macro with storage matu:vanhon spawn_params
