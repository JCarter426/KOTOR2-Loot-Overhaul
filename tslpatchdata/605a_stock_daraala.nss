#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		int nItemQuantity = 1;
		string sItemName = GetTreasureNormal(Random(5) + 5, 440);
		CreateItemOnObject(sItemName, GetObjectByTag("store_daraala", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(5) + 9, 440);
		CreateItemOnObject(sItemName, GetObjectByTag("store_daraala", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(5) + 13, 440);
		CreateItemOnObject(sItemName, GetObjectByTag("store_daraala", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(5) + 13, 244);
		CreateItemOnObject(sItemName, GetObjectByTag("store_daraala", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(5) + 13, 244);
		CreateItemOnObject(sItemName, GetObjectByTag("store_daraala", 0), nItemQuantity, 0);
		int i;
		int j;
		for (i = 6; i < 21; i++) {
			string sItem = GetTreasureNormal(i, 500);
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
			CreateItemOnObject(sItemName, GetObjectByTag("store_daraala", 0), nItemQuantity, 0);
		}
	}
}