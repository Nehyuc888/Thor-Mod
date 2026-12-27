advancement revoke @s only thor:stormbreaker
execute unless items entity @s weapon.mainhand thor:stormbreaker run return fail
execute if score @s thor_sb matches 1.. run return fail
scoreboard players set @s thor_sb 80
execute at @e[distance=..7,nbt={HurtTime:10s},type=!player,limit=1,sort=nearest] run tag @e[distance=..4,type=!player,type=!item,type=!armor_stand,type=!villager] add thor_stormbreaker
schedule function thor:stormbreaker_descarga 12t append
