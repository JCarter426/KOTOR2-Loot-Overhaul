#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	if (GetGlobalNumber("500OND_DarkSide_Iziz") == 0) {
		PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
		GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
		GN_SetListeningPatterns();
		SetLocalNumber(OBJECT_SELF, 11, 6);
		GN_WalkWayPoints();
	}
	else {
		DestroyObject(OBJECT_SELF, 0.0, FALSE, 0.0, 0);
	}
}