# 1. If already crafted before, delete 1 duplicate sword from whoever just crafted it
execute if data storage v-smp:global {lifesteal_crafted:1b} run clear @s minecraft:diamond_sword[minecraft:enchantments~[{"enchantments":"v-smp:lifesteal2"}]] 1

# 2. If this is the very first craft, announce and lock the recipe
execute unless data storage v-smp:global {lifesteal_crafted:1b} run tellraw @a {"text":"The Life Steal Sword has been forged!","color":"gold","bold":true}
data modify storage v-smp:global lifesteal_crafted set value 1b
recipe take @a v-smp:lifesteal

# 3. Revoke your advancement (crafted_lifesteal.json) so future craft attempts trigger step 1
advancement revoke @s only v-smp:crafted_lifesteal
