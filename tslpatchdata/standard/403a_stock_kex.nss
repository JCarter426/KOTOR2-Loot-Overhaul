#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		object oStore = GetObjectByTag("kexsstore");
		int nItemQuantity = 1;
		string sItemName;
		int i;
		int j;
		for (i = 0; i < 21; i += 2) {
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
		// Any
		int nCategoryMask = 0xFFFFFFFF;
		PlaceTreasureUnique(oStore, 1, nCategoryMask);
	}
}