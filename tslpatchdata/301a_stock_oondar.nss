#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		int nItemQuantity = 1;
		string sItemName;
		CreateItemOnObject(GetTreasureNormal(Random(15) + 1, 100), GetObjectByTag("OondarStore", 0), nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(22) + 1, 100), GetObjectByTag("OondarStore", 0), nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(22) + 1, 100), GetObjectByTag("OondarStore", 0), nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(15) + 1, 200), GetObjectByTag("OondarStore", 0), nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(15) + 1, 300), GetObjectByTag("OondarStore", 0), nItemQuantity, 0);
		CreateItemOnObject(GetTreasureNormal(Random(15) + 1, 400), GetObjectByTag("OondarStore", 0), nItemQuantity, 0);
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
			CreateItemOnObject(sItemName, GetObjectByTag("OondarStore", 0), nItemQuantity, 0);
		}
	}
}