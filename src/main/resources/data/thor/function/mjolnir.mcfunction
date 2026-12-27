advancement revoke @s only thor:mjolnir
execute unless items entity @s weapon.mainhand thor:mjolnir run return fail
execute if score @s thor_mj matches 1.. run return fail
scoreboard players set @s thor_mj 60
execute as @e[distance=..7,nbt={HurtTime:10s},type=!player,limit=1,sort=nearest] run tag @s add thor_mjolnir
schedule function thor:mjolnir_descarga 12t append
