#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		int nItemQuantity = 1;
		string sItemName = GetTreasureNormal(Random(15) + 1, 110);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 120);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 130);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 200);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 200);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(20) + 1, 310);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(20) + 1, 320);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(20) + 1, 330);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(20) + 1, 300);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(20) + 1, 300);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(20) + 1, 300);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 400);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		sItemName = GetTreasureNormal(Random(15) + 1, 400);
		CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		int i;
		int j;
		for (i = 0; i < 21; i++) {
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
			CreateItemOnObject(sItemName, GetObjectByTag("store_adum", 0), nItemQuantity, 0);
		}
	}
}