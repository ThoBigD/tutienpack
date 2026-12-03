# ==================== XỬ LÝ 1 ĐIỂM TRÊN BỀ MẶT NHÁT CHÉM ====================

# 1. Hiệu ứng vết nứt huyết nhận rực đỏ tại điểm chém
particle dust{color:[0.9,0.0,0.0],scale:2.0} ~ ~ ~ 0.4 0.2 0.4 0.05 4
particle dust{color:[0.2,0.0,0.0],scale:1.6} ~ ~ ~ 0.3 0.2 0.3 0.02 2

# 2. Gây sát thương các mục tiêu trúng đòn
execute as @e[distance=..1.5,tag=!matu_tramthien_hit,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker] unless entity @s[tag=matu_tramthien_caster] at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/hit

# 3. Nếu tia chém gặp mặt tường, phá mặt nổ một lần rồi tiếp tục xuyên qua.
execute if score #wall_hit matu_slash_lane matches 0 unless block ~ ~ ~ #matu:slash_pass_through run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast
execute if score #wall_hit matu_slash_lane matches 0 unless block ~ ~1 ~ #matu:slash_pass_through positioned ~ ~1 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast
execute if score #wall_hit matu_slash_lane matches 0 unless block ~ ~2 ~ #matu:slash_pass_through positioned ~ ~2 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast
execute if score #wall_hit matu_slash_lane matches 0 unless block ~ ~3 ~ #matu:slash_pass_through positioned ~ ~3 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast
execute if score #wall_hit matu_slash_lane matches 0 unless block ~ ~4 ~ #matu:slash_pass_through positioned ~ ~4 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast

# Sau vụ nổ mở mặt tường, tiếp tục khoét một lối xuyên rộng 3 block.
# Vành ngang được xử lý bởi spread_left/right ở mỗi bước raycast.
execute if score #wall_hit matu_slash_lane matches 1 unless block ~ ~ ~ #matu:slash_pass_through run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/break_block
execute if score #wall_hit matu_slash_lane matches 1 unless block ~ ~1 ~ #matu:slash_pass_through positioned ~ ~1 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/break_block
execute if score #wall_hit matu_slash_lane matches 1 unless block ~ ~-1 ~ #matu:slash_pass_through positioned ~ ~-1 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/break_block
execute if score #wall_hit matu_slash_lane matches 1 run return 0

# 4. Tìm mặt đất thật dưới từng ô, phá kín bề mặt rồi đào hào theo làn.
scoreboard players set #surface_found matu_slash_lane 0
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-1 ~ #matu:slash_pass_through positioned ~ ~-1 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-2 ~ #matu:slash_pass_through positioned ~ ~-2 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-3 ~ #matu:slash_pass_through positioned ~ ~-3 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-4 ~ #matu:slash_pass_through positioned ~ ~-4 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-5 ~ #matu:slash_pass_through positioned ~ ~-5 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-6 ~ #matu:slash_pass_through positioned ~ ~-6 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-7 ~ #matu:slash_pass_through positioned ~ ~-7 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-8 ~ #matu:slash_pass_through positioned ~ ~-8 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-9 ~ #matu:slash_pass_through positioned ~ ~-9 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-10 ~ #matu:slash_pass_through positioned ~ ~-10 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-11 ~ #matu:slash_pass_through positioned ~ ~-11 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-12 ~ #matu:slash_pass_through positioned ~ ~-12 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-13 ~ #matu:slash_pass_through positioned ~ ~-13 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-14 ~ #matu:slash_pass_through positioned ~ ~-14 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-15 ~ #matu:slash_pass_through positioned ~ ~-15 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
execute if score #surface_found matu_slash_lane matches 0 unless block ~ ~-16 ~ #matu:slash_pass_through positioned ~ ~-16 ~ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/surface_found
