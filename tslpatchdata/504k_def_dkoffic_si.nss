#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, TRUE);
	PlaceCritterTreasure(OBJECT_SELF, Random(3) + 1, 0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	object oExit = GetObjectByTag("To_502", 0);
	if (GetLocalBoolean(oExit, 52)) {
	}
	else {
		ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_FRIENDLY_1);
		SetLocalBoolean(OBJECT_SELF, 40, 1);
	}
}