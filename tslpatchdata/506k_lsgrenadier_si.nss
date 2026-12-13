#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	if (GetGlobalNumber("500OND_DarkSide_Iziz") == 0) {
		PlaceCritterTreasure(OBJECT_SELF, Random(3), 0);
		SetNPCAIStyle(OBJECT_SELF, NPC_AISTYLE_GRENADE_THROWER);
		GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
		GN_SetListeningPatterns();
		GN_WalkWayPoints();
	}
	else {
		DestroyObject(OBJECT_SELF, 0.0, TRUE, 0.0, 0);
	}
}