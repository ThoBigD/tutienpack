scoreboard players operation #blast_x2 matu_slash_lane = #blast_x matu_slash_lane
scoreboard players operation #blast_x2 matu_slash_lane *= #blast_x matu_slash_lane
scoreboard players operation #blast_y2 matu_slash_lane = #blast_y matu_slash_lane
scoreboard players operation #blast_y2 matu_slash_lane *= #blast_y matu_slash_lane
scoreboard players operation #blast_d2 matu_slash_lane = #blast_x2 matu_slash_lane
scoreboard players operation #blast_d2 matu_slash_lane += #blast_y2 matu_slash_lane
execute if score #blast_d2 matu_slash_lane <= #blast_r2 matu_slash_lane run data modify storage matu:slash wall_cell set value {x:0,y:0}
execute if score #blast_d2 matu_slash_lane <= #blast_r2 matu_slash_lane store result storage matu:slash wall_cell.x int 1 run scoreboard players get #blast_x matu_slash_lane
execute if score #blast_d2 matu_slash_lane <= #blast_r2 matu_slash_lane store result storage matu:slash wall_cell.y int 1 run scoreboard players get #blast_y matu_slash_lane
execute if score #blast_d2 matu_slash_lane <= #blast_r2 matu_slash_lane run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast_cell with storage matu:slash wall_cell
scoreboard players add #blast_x matu_slash_lane 1
execute if score #blast_x matu_slash_lane <= #blast_radius matu_slash_lane run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/wall_blast_column
