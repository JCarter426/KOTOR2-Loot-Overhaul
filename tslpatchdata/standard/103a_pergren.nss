#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, TRUE);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP, TRUE);
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS_MOBILE, TRUE);
	PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
	SetNPCAIStyle(OBJECT_SELF, NPC_AISTYLE_GRENADE_THROWER);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}