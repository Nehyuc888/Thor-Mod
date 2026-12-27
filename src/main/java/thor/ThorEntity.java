package thor;

import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.monster.zombie.Husk;
import net.minecraft.world.level.Level;

public class ThorEntity extends Husk {
    public ThorEntity(EntityType<? extends Husk> type, Level level) {
        super(type, level);
    }
}
