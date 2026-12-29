#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Sith Robe, Jedi Gear, Sith Gear
		int nCategoryMask = 0x0000000E;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			switch (Random(4) == 0) {
			case 0:
				PlaceTreasureUnique(GetRandomObjectByTag("MilLowPlstcCylin"), numberOfItems, nCategoryMask);
				break;
			case 1:
				PlaceTreasureUnique(GetRandomObjectByTag("CivilFootLker"), numberOfItems, nCategoryMask);
				break;
			case 2:
				PlaceTreasureUnique(GetRandomObjectByTag("MilHighMetalBox"), numberOfItems, nCategoryMask);
				break;
			case 3:
				PlaceTreasureUnique(GetRandomObjectByTag("MilHighPlstcCylin"), numberOfItems, nCategoryMask);
				break;
			}
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}