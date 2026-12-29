#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_PATH, TRUE);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, TRUE);
	PlaceCritterTreasure(OBJECT_SELF, Random(4) - 2, 0);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, TRUE);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	DelayCommand(0.4, GN_ResetDroidDeactivationState(OBJECT_SELF));
}