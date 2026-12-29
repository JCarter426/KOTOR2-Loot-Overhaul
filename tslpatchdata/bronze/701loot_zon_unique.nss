#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Sith Robe
		int nCategoryMask = 0x00000002;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			PlaceTreasureUnique(GetObjectByTag("corpse_tr_hss00" + IntToString(Random(6) + 1)), numberOfItems, nCategoryMask);
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}