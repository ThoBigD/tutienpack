### Luyện Thể
function matu:luyenthe/load
## Cương Bi
function matu:luyenthe/1_cuongbi/load
## Dịch Cân
function matu:luyenthe/2_dichcan/load
## Đoạn Cốt
function matu:luyenthe/3_doancot/load
## Huyết Ma
function matu:luyenthe/4_huyetma/load
execute as @a at @s run playsound ui.button.click master @a

### Hệ thống tử trận
scoreboard objectives add MaTu_Deaths deathCount
execute as @a at @s run attribute @s step_height base set 0.5

### Item
function matu:item/load

### Pháp Bảo Ma Đạo
function matu:phap_bao/van_hon_phien/load

### Mobs Spawn
# function matu:mobs/monster/zombie/spawn/load

### HP Display
# function matu:system/hp_display/load

scoreboard objectives add matu_zombie_random dummy

### Triggers & Menu Ma Tu
scoreboard objectives add matu_status trigger
scoreboard objectives add matu_menu trigger
scoreboard objectives add matu_skill trigger

# Triggers BẬT / TẮT riêng biệt
scoreboard objectives add ngukiem_on trigger
scoreboard objectives add ngukiem_off trigger
scoreboard objectives add bocpha_on trigger
scoreboard objectives add bocpha_off trigger
scoreboard objectives add hapthu_on trigger
scoreboard objectives add hapthu_off trigger
scoreboard objectives add matu_all_on trigger
scoreboard objectives add matu_all_off trigger

# Triggers toggle cũ
scoreboard objectives add toggle_ngukiem trigger
scoreboard objectives add toggle_bocpha trigger
scoreboard objectives add toggle_hapthu trigger
scoreboard objectives add toggle_tramthien trigger
scoreboard objectives add toggle_dash trigger
scoreboard objectives add toggle_diama trigger
scoreboard objectives add matu_open_tier2 trigger
scoreboard objectives add matu_open_tier5 trigger
scoreboard objectives add matu_open_tier6 trigger
scoreboard objectives add matu_open_tier7 trigger

scoreboard objectives add matu_menu_state dummy

# Triggers đột phá
scoreboard objectives add dotpha_tang4 trigger
scoreboard objectives add status_health health
scoreboard objectives add status_damage dummy

# Hệ thống Huyết Tế Đột Phá Tầng 4
scoreboard objectives add matu_sneak minecraft.custom:minecraft.sneak_time
scoreboard objectives add matu_huyette_timer dummy
scoreboard objectives add matu_huyette_sac dummy
scoreboard objectives add matu_huyette_tick dummy

# Hệ thống Thăng Cảnh Giới Thần Tốc (Full LvlUp)
scoreboard objectives add matu_full_lvlup_timer dummy "Full LvlUp Timer"

# Kỹ năng Huyết Dạ Kiếm: Kiếm Khí và hình dạng hào chém
scoreboard objectives add matu_kiem_khi_cd dummy "Huyet Da Kiem: Kiem Khi Cooldown"
scoreboard objectives add matu_kiem_khi_dmg dummy "Huyet Da Kiem: Kiem Khi Damage"
scoreboard objectives add matu_slash_lane dummy "Tram Thien Slash Lane"



scoreboard objectives add matu_f_swap minecraft.custom:minecraft.swap_item_with_offhand
scoreboard objectives add matu_f_swap_last dummy
scoreboard objectives add matu_double_jump_used dummy
scoreboard objectives add matu_huyette_owner dummy
scoreboard objectives add matu_huyette_uid dummy
scoreboard objectives add matu_huyette_mark_timer dummy
scoreboard objectives add matu_huyette_marked_target dummy
scoreboard objectives add matu_huyette_target dummy
scoreboard objectives add matu_huyette_timer dummy
scoreboard objectives add matu_huyette_cooldown dummy
scoreboard objectives add matu_huyette_amp dummy
scoreboard objectives add matu_huyette_absorb dummy
scoreboard objectives add matu_huyette_self_hp dummy
scoreboard objectives add matu_huyette_heal dummy
scoreboard objectives add matu_huyette_math dummy
scoreboard objectives add matu_t9_tick dummy
scoreboard objectives add matu_t9_hp dummy
scoreboard objectives add matu_t9_maxhp dummy
scoreboard objectives add matu_t9_cooldown dummy
scoreboard players set #twenty matu_huyette_math 20
scoreboard players set #fourhundred matu_huyette_math 400
scoreboard players set #minus_one matu_huyette_math -1

# Lò luyện đan Ma Tu (tương tác Brewing Stand)
scoreboard objectives add matu_brew_use minecraft.custom:minecraft.interact_with_brewingstand
scoreboard objectives add matu_brew_last dummy
scoreboard objectives add matu_brew_timer dummy

# Huyết Ngự Kiếm tự động đỡ projectile, hồi sau 2 giây
scoreboard objectives add matu_ngukiem_block_cd dummy
scoreboard objectives add matu_ngukiem_anim dummy
