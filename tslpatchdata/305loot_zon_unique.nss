#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Jedi Gear, Sith Gear, Hero Gear, Underworld Gear
		int nCategoryMask = 0x0000003C;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			PlaceTreasureUnique(GetRandomObjectByTag("MilHighLockerLg"), numberOfItems, nCategoryMask);
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}