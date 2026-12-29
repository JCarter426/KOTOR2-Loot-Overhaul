#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, TRUE);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, TRUE);
	if ((GetGlobalNumber("500OND_DarkSide_Iziz") == 1)) {
		PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
		SetNPCAIStyle(OBJECT_SELF, NPC_AISTYLE_HEALER);
		GN_SetHealPercentage(25);
		GN_SetHealThreshold(60);
		GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
		GN_SetListeningPatterns();
		GN_WalkWayPoints();
	}
	else {
		DestroyObject(OBJECT_SELF, 0.0, TRUE, 0.0, 0);
	}
}