#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DAMAGED);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH);
	PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}