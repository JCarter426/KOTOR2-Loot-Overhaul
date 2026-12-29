#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Any
		int nCategoryMask = 0xFFFFFFFF;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			switch (Random(2)) {
			case 0:
				PlaceTreasureUnique(GetRandomObjectByTag("MilHighMetalBox"), numberOfItems, nCategoryMask);
				break;
			case 1:
				PlaceTreasureUnique(GetRandomObjectByTag("MilMidMetalBox"), numberOfItems, nCategoryMask);
				break;
			}
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}