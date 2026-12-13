#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		int nItemQuantity = 1;
		string sItemName = GetTreasureNormal(Random(5) + 5, 300);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(5) + 10, 300);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(24) + 1, 320);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(5) + 15, 320);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(5) + 15, 330);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(10) + 10, 330);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(10) + 10, 330);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 210);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 220);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 230);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 200);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 400);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 400);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 400);
		CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		int i;
		int j;
		for (i = 0; i < 25; i += 2) {
			string sItem = GetTreasureNormal(i + Random(2), 100);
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
			CreateItemOnObject(sItemName, GetObjectByTag("margar_store", 0), nItemQuantity, 0);
		}
	}
}