#include "k_inc_treas_k2"

void main() {
	if(!GetLocalBoolean(OBJECT_SELF, 57)) {
		SetLocalBoolean(OBJECT_SELF, 57, TRUE);
		
		int numberOfItems = 1;
		// Jedi Robe, Sith Robe, Jedi Gear, Sith Gear
		int nCategoryMask = 0x0000000F;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			PlaceCritterTreasureUnique(GetRandomObjectByTag("G_DARKJEDI04"), numberOfItems, nCategoryMask);
		}
		state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			PlaceCritterTreasureUnique(GetRandomObjectByTag("SithAppren"), numberOfItems, nCategoryMask);
		}
		
		RemoveHeartbeat(OBJECT_SELF);
		DestroyObject(OBJECT_SELF, 2.0, TRUE, 0.0, TRUE);
	}
}