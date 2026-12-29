#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 59) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 59, TRUE);
		int nItemQuantity;
		string sItemName;
		CreateItemOnObject("a_medium_05", GetObjectByTag("m_202_002", 0), 1, 0);
		CreateItemOnObject("a_belt_10", GetObjectByTag("m_202_002", 0), 1, 0);
		CreateItemOnObject("a_glove_07", GetObjectByTag("m_202_002", 0), 1, 0);
		CreateItemOnObject("u_m_edge_05", GetObjectByTag("m_202_002", 0), 1, 0);
		CreateItemOnObject("u_r_targ_04", GetObjectByTag("m_202_002", 0), 1, 0);
		CreateItemOnObject("w_brifle_13", GetObjectByTag("m_202_002", 0), 1, 0);
		int i;
		int j;
		for (i = 0; i < 22; i++) {
			string sItem = GetTreasureNormal(i, 0);
			nItemQuantity = 1;
			if ((j = FindSubString(sItem, "[")) >= 0) {
                nItemQuantity = StringToInt(GetSubString(sItem, j + 1, 4));
                sItemName = GetSubString(sItem, 0, j);
			}
			else {
				sItemName = sItem;
			}
			CreateItemOnObject(sItemName, GetObjectByTag("m_202_002", 0), nItemQuantity, 0);
		}
	}
}