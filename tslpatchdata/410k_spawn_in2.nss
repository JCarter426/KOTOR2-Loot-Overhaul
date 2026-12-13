#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR, TRUE);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP, TRUE);
	GN_SetWalkWayPointsSeries(2);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
	GN_WalkWayPoints();
}