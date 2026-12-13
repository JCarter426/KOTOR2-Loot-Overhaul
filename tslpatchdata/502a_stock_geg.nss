#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		int nItemQuantity = 1;
		string sItemName;
		string sItem;
		int i;
		int j;
		for (i = 0; i < 20; i++) {
			if (i > 10) {
				sItem = GetTreasureNormal(i, 400);
			}
			else {
				sItem = GetTreasureNormal(i, 0);
			}
			nItemQuantity = 1;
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