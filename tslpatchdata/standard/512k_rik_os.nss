#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_PAUSE_SHORT);
	GN_SetWalkWayPointsSeries(2);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT);
	PlaceCritterTreasure(OBJECT_SELF, Random(3) + 1, 0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	PlaceCritterTreasure(OBJECT_SELF, 1, 321);
	GN_WalkWayPoints();
}