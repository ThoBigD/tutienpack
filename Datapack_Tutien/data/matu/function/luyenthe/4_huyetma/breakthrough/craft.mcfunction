# ==================== TỰ THÂN HUYẾT TẾ LUYỆN PHÙ ====================
# Điều kiện: Luyện Thể Tầng 3, Ma Khí >= 300, ngồi xổm (Shift) 2 giây gần 3 vật phẩm:
# 1x Crying Obsidian + 1x Redstone Block + 1x Glass Bottle

execute unless entity @s[tag=luyenthe3,scores={MaTu_MaKhi=300..}] run return 0
execute unless entity @s[scores={matu_sneak=40..}] run return 0

# Kiểm tra sự hiện diện của 3 nguyên liệu mặt đất trong bán kính 2.5 block
execute unless entity @e[type=item,distance=..2.5,nbt={Item:{id:"minecraft:crying_obsidian"}}] run return 0
execute unless entity @e[type=item,distance=..2.5,nbt={Item:{id:"minecraft:redstone_block"}}] run return 0
execute unless entity @e[type=item,distance=..2.5,nbt={Item:{id:"minecraft:glass_bottle"}}] run return 0

# 1. Reset bộ đếm Shift để tránh kích hoạt liên hoàn
scoreboard players set @s matu_sneak 0

# 2. Tiêu hao sinh mệnh của chính người chơi (Tự trích huyết: 5 tim sát thương phép)
damage @s 10 minecraft:magic

# 3. Hiệu ứng âm thanh và hạt máu ngưng tụ
playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 2 0.7
playsound minecraft:entity.player.hurt master @s ~ ~ ~ 2 0.8
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 2 0.6
playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 2 0.8

execute at @s run particle dust{color:[0.85,0.0,0.0],scale:2.0} ~ ~1 ~ 0.5 0.5 0.5 0.1 60
execute at @s run particle dust{color:[0.1,0.0,0.0],scale:1.5} ~ ~0.5 ~ 0.3 0.3 0.3 0.05 40
execute at @s run particle block{block_state:{Name:redstone_block}} ~ ~0.5 ~ 0.5 0.5 0.5 0.1 30

# 4. Tiêu thụ 1 nguyên liệu của mỗi loại
kill @e[type=item,distance=..2.5,sort=nearest,limit=1,nbt={Item:{id:"minecraft:crying_obsidian"}}]
kill @e[type=item,distance=..2.5,sort=nearest,limit=1,nbt={Item:{id:"minecraft:redstone_block"}}]
kill @e[type=item,distance=..2.5,sort=nearest,limit=1,nbt={Item:{id:"minecraft:glass_bottle"}}]

# 5. Ban tặng Huyết Ma Tế Phù
function matu:item/base/tran_phu/huyet_ma_te_phu

# 6. Thông báo
title @s actionbar {"text":"[Tự Thân Huyết Tế] Ngưng kết thành công Huyết Ma Tế Phù!","color":"dark_red","bold":true}
tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_red","bold":true},{"text":"Ngươi rạch tay trích máu phàm nhân, ma khí sục sôi ngưng kết thành ","color":"red"},{"text":"[Huyết Ma Tế Phù]","color":"dark_red","bold":true},{"text":"! Hãy chuẩn bị kỹ lưỡng trước khi kích hoạt!","color":"gray"}]
