tag @s remove matu_brewing
scoreboard players set @s matu_brew_timer 0
give @s minecraft:paper[custom_name={"text":"Huyết Ma Đan","color":"dark_red","bold":true,"italic":false},lore=[{"text":"Đan dược luyện từ Huyết Liên, U Minh Thảo và Ma Cốt Phấn.","color":"gray","italic":false},{"text":"Yêu cầu: Luyện Thể Tầng 3, 300 Ma Khí. Ăn để đột phá Tầng 4.","color":"gold","italic":false}],food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:1.6,animation:eat},max_stack_size=1,custom_model_data={strings:["ma_huyet_dan"]},custom_data={matu:{item_type:"dan_duoc",id:"huyet_ma_dan_t4"}}] 1
playsound minecraft:block.brewing_stand.brew master @s ~ ~ ~ 1 1.2
title @s actionbar {"text":"Luyện đan thành công: Huyết Ma Đan","color":"gold","bold":true}
