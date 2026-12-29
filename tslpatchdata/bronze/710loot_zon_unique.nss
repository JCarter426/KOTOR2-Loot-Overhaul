#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Jedi Gear, Sith Gear, Underworld Gear
		int nCategoryMask = 0x0000002C;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			switch (Random(2)) {
			case 0:
				PlaceTreasureUnique(GetRandomObjectByTag("skullcorpse"), numberOfItems, nCategoryMask);
				break;
			case 1:
				PlaceTreasureUnique(GetRandomObjectByTag("cjar001"), numberOfItems, nCategoryMask);
				break;
			}
			
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}