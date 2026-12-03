# ==================== LOAD LUYỆN THỂ TẦNG 4: HUYẾT MA ====================
scoreboard objectives add matu_huyetma_tick dummy
scoreboard objectives add dotpha_tang4 trigger
scoreboard objectives add status_health health
scoreboard objectives add status_damage dummy
scoreboard objectives add matu_macong dummy "Ma Tu: Ma Cong"
scoreboard objectives add matu_kiem_macong dummy "Ma Tu: Kiem Ma Cong"
scoreboard objectives add matu_kiem_step dummy "Ma Tu: Kiem Step"
scoreboard objectives add matu_sneak minecraft.custom:minecraft.sneak_time
scoreboard objectives add matu_huyette_timer dummy
scoreboard objectives add matu_huyette_sac dummy
scoreboard objectives add matu_huyette_tick dummy

# Load các kỹ năng bị động Tầng 4
function matu:luyenthe/4_huyetma/skills/sat_sinh_doat_huyet/load
function matu:luyenthe/4_huyetma/skills/tu_luyen_ma_cong/load

# Load kỹ năng chủ động: Huyết Nguyệt Trảm Thiên
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/load
