clear @s minecraft:diamond 64
advancement grant @s only v-smp:shop_open
give @s minecraft:stick[item_name="Knockback Stick",rarity=rare,enchantments={knockback:10},max_stack_size=1]
tellraw @s ["\n",{text:"Item Purchased! ",color:green,bold:true},{atlas:"minecraft:gui",sprite:"icon/checkmark"},"\n"]
execute at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~