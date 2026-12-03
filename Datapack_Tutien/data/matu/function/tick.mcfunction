### Hệ thống tử trận (Reset tu vi về level 0 lúc nhập ma)
execute as @a[scores={MaTu_Deaths=1..}] at @s run function matu:system/death/tick

### Lò luyện đan Ma Tu: bắt sự kiện tương tác Brewing Stand, xử lý từng người chơi
scoreboard players add @a matu_brew_use 0
scoreboard players add @a matu_brew_last 0
execute as @a if score @s matu_brew_use > @s matu_brew_last run function matu:alchemy/interact
execute as @a run scoreboard players operation @s matu_brew_last = @s matu_brew_use
execute as @a[tag=matu_brewing] run function matu:alchemy/tick
### Sử dụng vật phẩm Tẩu Hỏa Nhập Ma
execute as @a[scores={MaTu_RightClick=1..},nbt={SelectedItem:{id:"minecraft:paper",components:{"minecraft:custom_data":{matu:{id:"tau_hoa_nhap_ma"}}}}}] at @s run function matu:item/using/tau_hoa_nhap_ma

### Sử dụng Huyết Ma Tế Phù (Đột phá Luyện Thể Tầng 4)
execute as @a[scores={MaTu_RightClick=1..},nbt={SelectedItem:{id:"minecraft:paper",components:{"minecraft:custom_data":{matu:{id:"huyet_ma_te_phu"}}}}}] at @s run function matu:luyenthe/4_huyetma/breakthrough/use

### Hệ thống Thăng Cảnh Giới Thần Tốc (Full LvlUp)
execute as @a[tag=matu_full_lvlup_active] at @s run function matu:system/full_lvlup/tick

### Tick của các binh pháp luyện thể
execute as @a[tag=MaTu] at @s run function matu:luyenthe/tick
## Không chọn Ma Tu thì không có Ma khí
scoreboard players set @a[tag=!MaTu] MaTu_MaKhi 0

### Tick của mobs đặc biệt spawn trong ban đêm / Logic của mobs đặc biệt
function matu:mobs/monster/tick
function matu:mobs/monster/zombie/mobs/default

### Menu & Trigger Ma Tu
function matu:menu/matu/tick

### Tick của HP Display
# function matu:system/hp_display/tick

### Pháp Bảo Ma Đạo: Vạn Hồn Phiên
function matu:phap_bao/van_hon_phien/tick

### Tick Item
function matu:item/tick
scoreboard players set @a leftclick 0
scoreboard players set @a rightclick 0
execute as @e[scores={matu_huyette_mark_timer=1..}] run scoreboard players remove @s matu_huyette_mark_timer 1
