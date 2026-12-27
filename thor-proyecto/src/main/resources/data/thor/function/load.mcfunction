scoreboard objectives add thor dummy
scoreboard objectives add thor_cd dummy
scoreboard objectives add thor_uso minecraft.used:thor.poder
execute unless score #estado thor matches 0.. run scoreboard players set #estado thor 0
bossbar add thor:boss {text:"Thor, Dios del Trueno",color:"aqua"}
bossbar set thor:boss max 400
bossbar set thor:boss color blue
scoreboard objectives add thor_mj dummy
scoreboard objectives add thor_sb dummy
execute unless score #muertes thor matches 0.. run scoreboard players set #muertes thor 0
