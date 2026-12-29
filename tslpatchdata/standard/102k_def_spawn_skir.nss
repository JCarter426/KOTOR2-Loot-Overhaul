#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, TRUE);
	PlaceCritterTreasure(OBJECT_SELF, Random(5) - 3, 0);
	SetNPCAIStyle(OBJECT_SELF, NPC_AISTYLE_SKIRMISH);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}