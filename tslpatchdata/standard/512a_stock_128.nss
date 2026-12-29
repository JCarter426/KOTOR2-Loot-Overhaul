#include "k_inc_quest_hk"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		int nItemQuantity = 1;
		string sItemName;
		GiveHKPart("store_128");
		int i;
		int j;
		for (i = 0; i < 20; i++) {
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
			CreateItemOnObject(sItemName, GetObjectByTag("store_128", 0), nItemQuantity, 0);
		}
	}
}