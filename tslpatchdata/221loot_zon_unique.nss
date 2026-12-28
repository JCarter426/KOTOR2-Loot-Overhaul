#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Sith Robe, Sith Gear
		int nCategoryMask = 0x0000000A;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			switch (Random(2)) {
			case 0:
				PlaceCritterTreasureUnique(GetObjectByTag("SithAssassin"), numberOfItems, nCategoryMask);
				break;
			case 1:
				PlaceCritterTreasureUnique(GetObjectByTag("SithAssassin_B"), numberOfItems, nCategoryMask);
				break;
			case 2:
				PlaceCritterTreasureUnique(GetObjectByTag("SithAssassin_C"), numberOfItems, nCategoryMask);
				break;
			case 3:
				PlaceCritterTreasureUnique(GetObjectByTag("SithAssassin_D"), numberOfItems, nCategoryMask);
				break;
			}
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}