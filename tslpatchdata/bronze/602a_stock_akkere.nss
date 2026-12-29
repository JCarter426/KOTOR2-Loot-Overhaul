#include "k_inc_quest_hk"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		int nItemQuantity = 1;
		string sItemName;
		GiveHKPart("store_adum001");
		sItemName = GetTreasureNormal(Random(15) + 1, 500);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum001", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 500);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum001", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 500);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum001", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 500);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum001", 0), nItemQuantity, 0);
		int i;
		int j;
		for (i = 0; i < 21; i += 2) {
			string sItem = GetTreasureNormal(i, 500);
			nItemQuantity = 1;
			if ((j = FindSubString(sItem, "[")) >= 0) {
                nItemQuantity = StringToInt(GetSubString(sItem, j + 1, 4));
                sItemName = GetSubString(sItem, 0, j);
			}
			else {
				sItemName = sItem;
			}
			CreateItemOnObject(sItemName, GetObjectByTag("store_adum001", 0), nItemQuantity, 0);
		}
	}
}