#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Sith Robe, Jedi Gear, Sith Gear
		int nCategoryMask = 0x0000000E;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			switch (Random(2) == 0) {
			case 0:
				PlaceCritterTreasureUnique(GetRandomObjectByTag("g_darkjedi01_e3"), numberOfItems, nCategoryMask);
				break;
			case 1:
				PlaceCritterTreasureUnique(GetRandomObjectByTag("sith_warrior"), numberOfItems, nCategoryMask);
				break;
			}
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}