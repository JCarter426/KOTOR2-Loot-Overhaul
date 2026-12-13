#include "k_inc_quest_hk"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, TRUE);
		int nItemQuantity = 1;
		string sItemName;
		GiveHKPart("KodinStore");
		int i;
		int j;
		for (i = 0; i < 23; i += 2) {
			string sItem = GetTreasureNormal(i, 500);
			nItemQuantity = 1;
			if ((j = FindSubString(sItem, "[")) >= 0) {
                nItemQuantity = StringToInt(GetSubString(sItem, j + 1, 4));
                sItemName = GetSubString(sItem, 0, j);
			}
			else {
				sItemName = sItem;
			}
			CreateItemOnObject(sItemName, GetObjectByTag("KodinStore", 0), nItemQuantity, 0);
		}
	}
}