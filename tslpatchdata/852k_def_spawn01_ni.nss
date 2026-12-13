#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DAMAGED, TRUE);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, TRUE);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	SetGlobalNumber("000_RareItemChance", 100);
	PlaceCritterTreasure(OBJECT_SELF, 1, 244);
	GN_WalkWayPoints();
	SetNPCAIStyle(OBJECT_SELF, SW_FLAG_MALAK_AI_ON);
}