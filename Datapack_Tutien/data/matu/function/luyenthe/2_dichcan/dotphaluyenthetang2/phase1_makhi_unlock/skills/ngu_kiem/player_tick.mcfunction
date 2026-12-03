# ==================== ĐIỀU PHỐI MA KIẾM THEO TỪNG PLAYER (UUID) ====================

# 1. Đánh dấu người chơi đang được xử lý trong tick này
tag @s add current_sword_owner

# 2. Dùng UID số riêng để nhận diện kiếm và giá đỡ
execute unless score #next_uid matu_uid matches 1000.. run scoreboard players set #next_uid matu_uid 1000
execute unless score @s matu_uid matches 1.. run scoreboard players add #next_uid matu_uid 1
execute unless score @s matu_uid matches 1.. run scoreboard players operation @s matu_uid = #next_uid matu_uid
scoreboard players operation #current_kiem_khi_owner matu_uid = @s matu_uid

# 3. Chạy logic điều khiển thanh kiếm của người chơi này (truyền Storage sang hàm Macro)
execute as @e[tag=ma_kiem_display] if score @s matu_sword_id = #current_kiem_khi_owner matu_uid run tag @s add this_player_sword
execute as @e[tag=ma_kiem_carrier] if score @s matu_sword_id = #current_kiem_khi_owner matu_uid run tag @s add this_player_carrier
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/ngu_kiem/player_sword_tick

# 4. Gỡ đánh dấu tạm thời sau khi xử lý xong tick cho người chơi này
tag @s remove current_sword_owner
tag @e[tag=this_player_sword] remove this_player_sword
tag @e[tag=this_player_carrier] remove this_player_carrier
