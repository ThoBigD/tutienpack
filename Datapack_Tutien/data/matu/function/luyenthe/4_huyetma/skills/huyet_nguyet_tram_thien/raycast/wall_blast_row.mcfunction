scoreboard players operation #blast_x matu_slash_lane = #blast_min matu_slash_lane
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast_column
scoreboard players add #blast_y matu_slash_lane 1
execute if score #blast_y matu_slash_lane <= #blast_radius matu_slash_lane run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast_row
