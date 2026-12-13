#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"}

void main() {
	ActionPlayAnimation(ANIMATION_LOOPING_DANCE, 1.0, -1.0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
	GN_WalkWayPoints();
}