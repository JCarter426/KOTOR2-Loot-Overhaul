#include "k_inc_treas_k2"

void main() {
	string sItemName = GetTreasureSpecific(GetGlobalNumber("G_PC_LEVEL") - 3, 244);
	AurPostString(sItemName, 10, 10, 2.0);
	CreateItemOnObject(sItemName, GetPartyLeader(), 1, 0);
}