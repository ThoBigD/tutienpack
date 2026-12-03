# ==================== TRIEU HOI OAN HON DOC NHAT (MACRO) ====================
# Nhan macro param: $(type), $(name), $(dist_dmg)

# 1. Trieu hoi Marker dan duong tai tam mat nguoi choi
$execute at @s rotated ~ 0 run summon marker ^ ^1.6 ^0.5 {Tags:["matu_vanhon_spirit","vanhon_spirit_new","vanhon_type_$(type)"]}

# 2. Thiet lap thoi gian ton tai va sat thuong
scoreboard players set @e[tag=vanhon_spirit_new] vanhon_life 45
execute store result score @e[tag=vanhon_spirit_new] vanhon_dist_dmg run scoreboard players get #calc_dist_dmg vanhon_dist_dmg

# 3. Trieu hoi Item Display dau linh hon doc nhat
execute at @e[tag=vanhon_spirit_new] run summon item_display ~ ~ ~ {Tags:["matu_vanhon_spirit_model","vanhon_spirit_model_new"],teleport_duration:1,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.65f,0.65f,0.65f]}}

# Gan item model chinh xac cua loai quai da thu thap tu storage
data modify entity @e[tag=vanhon_spirit_model_new,limit=1] item set from storage matu:vanhon spawn_params.item

# 4. Don dep tag khoi tao
tag @e[tag=vanhon_spirit_new] remove vanhon_spirit_new
tag @e[tag=vanhon_spirit_model_new] remove vanhon_spirit_model_new
