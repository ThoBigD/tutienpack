# Gặp mặt đứng: tạo mặt nổ linh hồn tròn, rồi giữ trạng thái xuyên vật cản.
scoreboard players set #wall_hit matu_slash_lane 1
scoreboard players operation #blast_radius matu_slash_lane = @p[tag=matu_tramthien_caster] matu_slash_width
execute if score #blast_radius matu_slash_lane matches 1.. run scoreboard players add #blast_radius matu_slash_lane 1
execute if score #blast_radius matu_slash_lane matches 16.. run scoreboard players set #blast_radius matu_slash_lane 15
scoreboard players set #blast_neg1 matu_slash_lane -1
scoreboard players operation #blast_min matu_slash_lane = #blast_radius matu_slash_lane
scoreboard players operation #blast_min matu_slash_lane *= #blast_neg1 matu_slash_lane
scoreboard players operation #blast_r2 matu_slash_lane = #blast_radius matu_slash_lane
scoreboard players operation #blast_r2 matu_slash_lane *= #blast_radius matu_slash_lane
particle explosion_emitter ~ ~ ~ 0 0 0 0 1
particle minecraft:soul ~ ~ ~ 0.45 0.8 0.45 0.12 12
particle minecraft:sculk_soul ~ ~ ~ 0.35 1.0 0.35 0.16 8
particle dust{color:[1.0,0.0,0.05],scale:2.8} ~ ~ ~ 0.6 0.5 0.6 0.1 16
playsound minecraft:entity.generic.explode master @a[distance=..40] ~ ~ ~ 1.5 0.75
scoreboard players operation #blast_y matu_slash_lane = #blast_min matu_slash_lane
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast_row
