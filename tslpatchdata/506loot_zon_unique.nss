#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Jedi Robe, Jedi Gear
		int nCategoryMask = 0x00000005;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			PlaceTreasureUnique(GetObjectByTag("box_puzzle"), numberOfItems, nCategoryMask);
		}
		// Sith Robe, Sith Gear
		nCategoryMask = 0x0000000A;
		state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			PlaceTreasureUnique(GetObjectByTag("box_puzzle"), numberOfItems, nCategoryMask);
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}