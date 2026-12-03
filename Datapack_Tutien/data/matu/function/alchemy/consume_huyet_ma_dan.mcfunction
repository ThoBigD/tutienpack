execute if entity @s[tag=MaTu,tag=luyenthe3,scores={MaTu_MaKhi=300..},tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run function matu:luyenthe/4_huyetma/luyenthe4_up
execute unless entity @s[tag=luyenthe4,tag=luyenthe5,tag=luyenthe6,tag=luyenthe7,tag=luyenthe8,tag=luyenthe9] run function matu:alchemy/refund_huyet_ma_dan
advancement revoke @s only matu:eat_item/huyetma_dan
