# ==================== BẢNG TRẠNG THÁI MA TU ====================

tellraw @s {"text":""}
tellraw @s {"text":"        === MA ĐẠO TRẠNG THÁI ===","color":"dark_red","bold":true}
tellraw @s ["",{"text":" - Khí Huyết: ","color":"gray"},{"score":{"name":"@s","objective":"status_health"},"color":"red"},{"text":" | Ma Lực/Sát Thương: ","color":"gray"},{"score":{"name":"@s","objective":"status_damage"},"color":"gold"}]
tellraw @s ["",{"text":" - Ma Khí Hiện Tại: ","color":"gray"},{"score":{"name":"@s","objective":"MaTu_MaKhi"},"color":"dark_purple","bold":true},{"text":" Điểm","color":"light_purple"}]
tellraw @s ["",{"text":" - Ma Công Nội Tại: ","color":"gray"},{"score":{"name":"@s","objective":"matu_macong"},"color":"dark_red","bold":true},{"text":" Điểm","color":"red"}]
execute if score @s matu_kiem_macong matches 1.. run tellraw @s ["",{"text":" - Huyết Kiếm Tích Lũy: ","color":"gray"},{"score":{"name":"@s","objective":"matu_kiem_step"},"color":"gold","bold":true},{"text":"/10 (Tổng: ","color":"gray"},{"score":{"name":"@s","objective":"matu_kiem_macong"},"color":"yellow"},{"text":" Điểm)","color":"gray"}]
tellraw @s {"text":"-----------------------------","color":"dark_gray"}

# Cảnh giới Luyện Thể Ma Tu
execute if entity @s[tag=luyenthe0] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Tẩu Hỏa Nhập Ma (Khởi Đầu)","color":"dark_purple","bold":true}]
execute if entity @s[tag=luyenthe1] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Luyện Thể Tầng 1 - Cương Bi (Thiên Ma Cương Thân)","color":"dark_red","bold":true}]
execute if entity @s[tag=luyenthe2] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Luyện Thể Tầng 2 - Dịch Cân (Huyết Mạch Ma Biến)","color":"red","bold":true}]
execute if entity @s[tag=luyenthe3] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Luyện Thể Tầng 3 - Đoạn Cốt (Ma Cốt Bất Diệt)","color":"gold","bold":true}]
execute if entity @s[tag=luyenthe4] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Luyện Thể Tầng 4 - Huyết Ma (Ma Huyết Niết Bàn)","color":"dark_red","bold":true}]
execute if entity @s[tag=luyenthe5] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Luyện Thể Tầng 5 - Ma Giáp (Đao Thương Bất Nhập)","color":"dark_purple","bold":true}]
execute if entity @s[tag=luyenthe6] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Luyện Thể Tầng 6 - Sát Thần (Tu La Sát Vực)","color":"red","bold":true}]
execute if entity @s[tag=luyenthe7] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Luyện Thể Tầng 7 - Địa Ma (Địa Mạch Ma Thể)","color":"dark_red","bold":true}]
execute if entity @s[tag=luyenthe8] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Luyện Thể Tầng 8 - Thiên Ma (Thiên Ma Hóa Cảnh)","color":"dark_purple","bold":true}]
execute unless entity @s[tag=luyenthe0] unless entity @s[tag=luyenthe1] unless entity @s[tag=luyenthe2] unless entity @s[tag=luyenthe3] unless entity @s[tag=luyenthe4] unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] run tellraw @s ["",{"text":" - Ma Thể: ","color":"gray"},{"text":"Ma Đồ Sơ Nhập","color":"gray"}]

# Nút đột phá các tầng Luyện Thể
execute if entity @s[tag=luyenthe3,scores={MaTu_MaKhi=300..}] run tellraw @s ["",{"text":" >> ","color":"gold","bold":true},{"text":"[Luyện Huyết Ma Đan ở Brewing Stand để đột phá Tầng 4]","color":"red","bold":true}]
execute if entity @s[tag=luyenthe4,scores={MaTu_MaKhi=500..}] run tellraw @s ["",{"text":" >> ","color":"gold","bold":true},{"text":"[BẤM ĐỂ ĐỘT PHÁ LÊN TẦNG 5 - MA GIÁP]","color":"dark_purple","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"/trigger dotpha_tang5"}}]
execute if entity @s[tag=luyenthe5,scores={MaTu_MaKhi=800..}] run tellraw @s ["",{"text":" >> ","color":"gold","bold":true},{"text":"[BẤM ĐỂ ĐỘT PHÁ LÊN TẦNG 6 - SÁT THẦN]","color":"red","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"/trigger dotpha_tang6"}}]
execute if entity @s[tag=luyenthe6,scores={MaTu_MaKhi=1200..}] run tellraw @s ["",{"text":" >> ","color":"gold","bold":true},{"text":"[BẤM ĐỂ ĐỘT PHÁ LÊN TẦNG 7 - ĐỊA MA (1200 MA KHÍ)]","color":"dark_red","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"/trigger dotpha_tang7"}}]
execute if entity @s[tag=luyenthe7,scores={MaTu_MaKhi=1600..}] run tellraw @s ["",{"text":" >> ","color":"gold","bold":true},{"text":"[BẤM ĐỂ ĐỘT PHÁ LÊN TẦNG 8 - THIÊN MA (1600 MA KHÍ)]","color":"dark_purple","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"/trigger dotpha_tang8"}}]

# Đan dược luyện hóa
tellraw @s {"text":"-----=Huyết Đan Luyện Hóa=-----","color":"dark_gray"}
execute if entity @s[tag=tahuyetdan_eat] run tellraw @s ["",{"text":" - Tà Huyết Phá Chướng Đan: ","color":"gray"},{"text":"[Đã Nuốt]","color":"green"}]
execute unless entity @s[tag=tahuyetdan_eat] run tellraw @s ["",{"text":" - Tà Huyết Phá Chướng Đan: ","color":"gray"},{"text":"[Chưa Nuốt]","color":"dark_gray"}]

execute if entity @s[tag=hoancotdan_eat] run tellraw @s ["",{"text":" - Hoán Cốt Đoạt Tủy Đan: ","color":"gray"},{"text":"[Đã Nuốt]","color":"green"}]
execute unless entity @s[tag=hoancotdan_eat] run tellraw @s ["",{"text":" - Hoán Cốt Đoạt Tủy Đan: ","color":"gray"},{"text":"[Chưa Nuốt]","color":"dark_gray"}]

# Kỹ năng Ma Tu & Trạng thái
tellraw @s {"text":"-----=Kỹ Năng Ma Đạo=-----","color":"dark_gray"}

# 1. Ngự Kiếm
execute unless entity @s[tag=tahuyetdan_eat] run tellraw @s ["",{"text":" - Ngự Kiếm: ","color":"gray"},{"text":"[Chưa Mở Khóa]","color":"dark_gray"}]
execute if entity @s[tag=tahuyetdan_eat,tag=matu_off_ngukiem] run tellraw @s ["",{"text":" - Ngự Kiếm: ","color":"gray"},{"text":"[ĐANG TẮT]","color":"red"}]
execute if entity @s[tag=tahuyetdan_eat,tag=!matu_off_ngukiem] run tellraw @s ["",{"text":" - Ngự Kiếm: ","color":"gray"},{"text":"[ĐANG BẬT]","color":"green"}]

# 2. Bộc Phá
execute unless entity @s[tag=hoancotdan_eat] run tellraw @s ["",{"text":" - Bộc Phá: ","color":"gray"},{"text":"[Chưa Mở Khóa]","color":"dark_gray"}]
execute if entity @s[tag=hoancotdan_eat,tag=matu_off_bocpha] run tellraw @s ["",{"text":" - Bộc Phá: ","color":"gray"},{"text":"[ĐANG TẮT]","color":"red"}]
execute if entity @s[tag=hoancotdan_eat,tag=!matu_off_bocpha] run tellraw @s ["",{"text":" - Bộc Phá: ","color":"gray"},{"text":"[ĐANG BẬT]","color":"green"}]

# 3. Tà Huyết Hấp Thu
execute unless entity @s[tag=tahuyetdan_eat] run tellraw @s ["",{"text":" - Tà Huyết Hấp Thu: ","color":"gray"},{"text":"[Chưa Mở Khóa]","color":"dark_gray"}]
execute if entity @s[tag=tahuyetdan_eat,tag=matu_off_hapthu] run tellraw @s ["",{"text":" - Tà Huyết Hấp Thu: ","color":"gray"},{"text":"[ĐANG TẮT]","color":"red"}]
execute if entity @s[tag=tahuyetdan_eat,tag=!matu_off_hapthu] run tellraw @s ["",{"text":" - Tà Huyết Hấp Thu: ","color":"gray"},{"text":"[ĐANG BẬT]","color":"green"}]

# 4. Kỹ năng Bị Động & Chủ Động Tầng 4 (Huyết Ma)
execute if entity @s[tag=luyenthe4] run tellraw @s {"text":"-----=Nội Tại Huyết Ma (Tầng 4)=-----","color":"dark_red"}
execute if entity @s[tag=luyenthe4] run tellraw @s ["",{"text":" - Ma Huyết Niết Bàn: ","color":"gray"},{"text":"[TỰ ĐỘNG CHỮA LÀNH & NỐI LIỀN GÂN CỐT]","color":"dark_red","bold":true}]
execute if entity @s[tag=luyenthe4] run tellraw @s ["",{"text":" - Sát Sinh Đoạt Huyết: ","color":"gray"},{"text":"[HẤP HUYẾT THÔN PHỆ] ","color":"red","bold":true},{"text":"(Huyết Mạch: ","color":"gray"},{"score":{"name":"@s","objective":"matu_huyetmach"},"color":"gold","bold":true},{"text":"/50)","color":"gray"}]
execute if entity @s[tag=luyenthe4] run tellraw @s ["",{"text":" - Tu Luyện Ma Công: ","color":"gray"},{"text":"[CHU THIÊN TÍCH KHÍ & CUỒNG HUYẾT MA NỘ]","color":"dark_purple","bold":true}]
execute if entity @s[tag=luyenthe4] run tellraw @s ["",{"text":" - Huyết Nguyệt Trảm Thiên: ","color":"gray"},{"text":"[CHUỘT PHẢI KÍCH HOẠT VỚI HUYẾT DẠ KIẾM]","color":"gold","bold":true}]

# 5. Kỹ năng Bị Động Tầng 5 (Ma Giáp)
execute if entity @s[tag=luyenthe5] run tellraw @s {"text":"-----=Nội Tại Ma Giáp (Tầng 5)=-----","color":"dark_purple"}
execute if entity @s[tag=luyenthe5] run tellraw @s ["",{"text":" - Đao Thương Bất Nhập: ","color":"gray"},{"text":"[HỒI PHỤC HỘ THỂ MA GIÁP (ABSORPTION III)]","color":"light_purple","bold":true}]
execute if entity @s[tag=luyenthe5] run tellraw @s ["",{"text":" - Thủy Hỏa Bất Dịch: ","color":"gray"},{"text":"[MIỄN NHIỄM HOÀN TOÀN LỬA & NƯỚC]","color":"gold","bold":true}]
execute if entity @s[tag=luyenthe5] run tellraw @s ["",{"text":" - Vảy Đen Ngoại Hóa: ","color":"gray"},{"text":"[MA VẢY BẢO HỘ KHÍ HUYẾT]","color":"dark_gray","bold":true}]

# 6. Kỹ năng Bị Động Tầng 6 (Sát Thần)
execute if entity @s[tag=luyenthe6] run tellraw @s {"text":"-----=Nội Tại Sát Thần (Tầng 6)=-----","color":"red"}
execute if entity @s[tag=luyenthe6] run tellraw @s ["",{"text":" - Tu La Sát Vực: ","color":"gray"},{"text":"[SÁT THẦN UY ÁP (PHẠM VI 8 BLOCK)]","color":"dark_red","bold":true}]
execute if entity @s[tag=luyenthe6] run tellraw @s ["",{"text":" - Đóng Băng Tinh Thần: ","color":"gray"},{"text":"[LÀM CHẬM IV & SUY YẾU III & BÓNG TỐI]","color":"red","bold":true}]

# 7. Kỹ năng chủ động và nội tại Tầng 6-8
execute if entity @s[tag=luyenthe6] run tellraw @s ["",{"text":" - Kích hoạt Dash: ","color":"gray"},{"text":"[NHẤN SHIFT]","color":"gold","bold":true}]
execute if entity @s[tag=luyenthe7] run tellraw @s {"text":"-----=Địa Mạch Ma Thể (Tầng 7)=-----","color":"dark_red"}
execute if entity @s[tag=luyenthe7] run tellraw @s ["",{"text":" - Địa Mạch Ma Thể: ","color":"gray"},{"text":"[ĐỨNG ĐẤT HỒI PHỤC MÁU & MA KHÍ]","color":"gold","bold":true}]
execute if entity @s[tag=luyenthe7] run tellraw @s ["",{"text":" - Huyết Tế: ","color":"gray"},{"text":"[ĐÁNH TRÚNG MỤC TIÊU, ĐÁNH DẤU 3 GIÂY; BẤM F ĐỂ HUYẾT TẾ]","color":"dark_red","bold":true}]
execute if entity @s[tag=luyenthe8] run tellraw @s {"text":"-----=Thiên Ma Hóa Cảnh (Tầng 8)=-----","color":"dark_purple"}
execute if entity @s[tag=luyenthe8] run tellraw @s ["",{"text":" - Thiên Ma Hóa Cảnh: ","color":"gray"},{"text":"[KHÁNG HIỆU ỨNG XẤU & GIẢM SÁT THƯƠNG]","color":"light_purple","bold":true}]
execute if entity @s[tag=luyenthe8] run tellraw @s ["",{"text":" - Hộ Thể Thiên Ma: ","color":"gray"},{"text":"[TỰ TẠO MA GIÁP KHI MÁU DƯỚI 25%, HỒI CHIÊU 30 GIÂY]","color":"gold","bold":true}]

# 9. Pháp Bảo Ma Đạo
execute if score @s vanhon_souls matches 1.. run tellraw @s {"text":"-----=Pháp Bảo Ma Đạo=-----","color":"dark_purple"}
execute if score @s vanhon_souls matches 1.. run tellraw @s ["",{"text":" - Vạn Hồn Phiên: ","color":"gray"},{"text":"[TIẾN CẤP OÁN KHÍ] ","color":"dark_purple","bold":true},{"text":"(Tàn Hồn Thu Nạp: ","color":"gray"},{"score":{"name":"@s","objective":"vanhon_souls"},"color":"aqua","bold":true},{"text":")","color":"gray"}]
execute if score @s vanhon_souls matches 0 if items entity @s weapon.mainhand brush[custom_data={matu_weapon:"van_hon_phien"}] run tellraw @s {"text":"-----=Pháp Bảo Ma Đạo=-----","color":"dark_purple"}
execute if score @s vanhon_souls matches 0 if items entity @s weapon.mainhand brush[custom_data={matu_weapon:"van_hon_phien"}] run tellraw @s ["",{"text":" - Vạn Hồn Phiên: ","color":"gray"},{"text":"[CHƯA CÓ HỒN] ","color":"dark_gray"},{"text":"(Tiêu diệt sinh linh có tỉ lệ 1% thu nạp hồn)","color":"gray"}]

tellraw @s {"text":""}
tellraw @s ["",{"text":" >> ","color":"gold","bold":true},{"text":"[BẤM VÀO ĐÂY ĐỂ MỞ MENU BẬT/TẮT KỸ NĂNG]","color":"yellow","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"/trigger matu_menu"}}]
