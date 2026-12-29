#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Sith Gear, Underworld Gear
		int nCategoryMask = 0x00000028;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			PlaceTreasureUnique(GetRandomObjectByTag("MilHighMetalBox"), numberOfItems, nCategoryMask);
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}