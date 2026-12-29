#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR, TRUE);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_START_AT_NEAREST, TRUE);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
	SetNPCAIStyle(OBJECT_SELF, NPC_AISTYLE_GRENADE_THROWER);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, TRUE);
}