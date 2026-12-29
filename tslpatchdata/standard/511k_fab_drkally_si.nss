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
	if (!GetLocalBoolean(oExit, 42)) {
		if (GetLocalBoolean(oExit, 40)) {
			ClearAllActions();
			DestroyObject(OBJECT_SELF, 0.0, TRUE, 0.0, 0);
		}
		else {
			ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_FRIENDLY_1);
			PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
		}
	}
	else {
		ActionUnequipItem(GetObjectByTag("w_brifle_04", 1), 0);
	}
}