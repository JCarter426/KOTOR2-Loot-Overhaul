#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Jedi Robe
		int nCategoryMask = 0x00000001;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			switch (Random(2)) {
			case 0:
				PlaceTreasureUnique(GetRandomObjectByTag("footlocker_ll"), numberOfItems, nCategoryMask);
				break;
			case 1:
				PlaceTreasureUnique(GetRandomObjectByTag("footlocker_llt"), numberOfItems, nCategoryMask);
				break;
			}
		}
		// Jedi Gear
		nCategoryMask = 0x00000004;
		state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			switch (Random(2)) {
			case 0:
				PlaceTreasureUnique(GetRandomObjectByTag("footlocker_mlt"), numberOfItems, nCategoryMask);
				break;
			case 1:
				PlaceTreasureUnique(GetRandomObjectByTag("lg_locker_ll"), numberOfItems, nCategoryMask);
				break;
			}
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}