#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		object oStore = GetObjectByTag("OondarStore");
		int nItemQuantity = 1;
		string sItemName;
		CreateItemOnObject(GetTreasureNormal(Random(15) + 1, 100), oStore, nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(22) + 1, 100), oStore, nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(22) + 1, 100), oStore, nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(15) + 1, 200), oStore, nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(15) + 1, 300), oStore, nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(15) + 1, 400), oStore, nItemQuantity, 0);
		int i;
		int j;
		for (i = 0; i < 23; i += 2) {
			string sItem = GetTreasureNormal(i, 0);
			if (i < 10) {
				nItemQuantity = Random(2) + 1;
			}
			else {
				nItemQuantity = 1;
			}
			if ((j = FindSubString(sItem, "[")) >= 0) {
                nItemQuantity = StringToInt(GetSubString(sItem, j + 1, 4));
                sItemName = GetSubString(sItem, 0, j);
			}
			else {
				sItemName = sItem;
			}
			CreateItemOnObject(sItemName, oStore, nItemQuantity, 0);
		}
		// Hero Gear
		int nCategoryMask = 0x00000010;
		PlaceTreasureUnique(oStore, 1, nCategoryMask);
		// Underworld Gear
		int nCategoryMask = 0x00000020;
		PlaceTreasureUnique(oStore, 1, nCategoryMask);
	}
}