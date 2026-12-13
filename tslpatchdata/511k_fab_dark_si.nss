#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	SetLocalBoolean(OBJECT_SELF, 38, TRUE);
	object oExit = GetObjectByTag("To_504", 0);
	if (GetLocalBoolean(oExit, 40)) {
		ClearAllActions();
		DestroyObject(OBJECT_SELF, 0.0, TRUE, 0.0, 0);
	}
	else {
		PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
	}
	ActionMoveToObject(GetObjectByTag("From_403DXN", 0), TRUE, 1.0);
}