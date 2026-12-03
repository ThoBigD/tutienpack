# Không tác động block không phá được. Tất cả block khác (kể cả cây/cỏ/đồ trang trí)
# đều bị xóa; bedrock và barrier luôn được giữ nguyên.
execute if block ~ ~ ~ minecraft:bedrock run return 0
execute if block ~ ~ ~ minecraft:barrier run return 0
execute if block ~ ~ ~ #matu:slash_pass_through run return 0

# Hạt vỡ theo loại block, tạo cảm giác nổ kiểu TNT nhưng không sinh hàng loạt item.
execute if block ~ ~ ~ #minecraft:dirt run particle block{block_state:{Name:"minecraft:dirt"}} ~ ~ ~ 0.35 0.35 0.35 0.08 6
execute if block ~ ~ ~ #minecraft:logs run particle block{block_state:{Name:"minecraft:oak_log"}} ~ ~ ~ 0.35 0.35 0.35 0.08 6
execute if block ~ ~ ~ #minecraft:sand run particle block{block_state:{Name:"minecraft:sand"}} ~ ~ ~ 0.35 0.35 0.35 0.08 6
execute if block ~ ~ ~ minecraft:gravel run particle block{block_state:{Name:"minecraft:gravel"}} ~ ~ ~ 0.35 0.35 0.35 0.08 6
execute if block ~ ~ ~ minecraft:stone_bricks run particle block{block_state:{Name:"minecraft:stone_bricks"}} ~ ~ ~ 0.35 0.35 0.35 0.08 6
execute unless block ~ ~ ~ #minecraft:dirt unless block ~ ~ ~ #minecraft:logs unless block ~ ~ ~ #minecraft:sand unless block ~ ~ ~ minecraft:gravel unless block ~ ~ ~ minecraft:stone_bricks run particle block{block_state:{Name:"minecraft:stone"}} ~ ~ ~ 0.35 0.35 0.35 0.08 6

# Loot đúng tool chỉ rơi ở 1/10 block bị phá.
execute if predicate matu:random_10 run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/drop_debris with storage matu:slash debris
setblock ~ ~ ~ minecraft:air
