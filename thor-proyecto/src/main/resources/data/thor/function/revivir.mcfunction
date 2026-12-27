advancement revoke @s only thor:trono
execute unless items entity @s weapon.mainhand *[custom_data~{thor_rayo:1b}] run return run title @s actionbar {text:"Necesitás la Botella de Rayo en la mano",color:"red"}
execute if entity @e[type=thor:thor,tag=thor_boss] run return fail
clear @s glass_bottle[custom_data~{thor_rayo:1b}] 1
execute at @e[type=interaction,tag=thor_int,limit=1,sort=nearest] run function thor:invocar
