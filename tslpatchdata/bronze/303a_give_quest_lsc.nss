#include "k_inc_treas_k2"

void main() {
	int i = 1;
	string sItemPrefix = "lspart0";
	string sItemName;
	string sParam = GetScriptStringParameter();
	object oItem = OBJECT_SELF;
	object oContainer = OBJECT_SELF;
	if (GetJournalEntry("LightsaberQuest") < 40) {
		while (GetIsObjectValid(oItem)) {
			sItemName = sItemPrefix + IntToString(i);
			oItem = GetItemPossessedBy(GetPartyLeader(), sItemName);
			i++;
		}
		AddJournalQuestEntry("LightsaberQuest", 10 * i, FALSE);
	}
	else {
		sItemName = GetTreasureSpecific(GetGlobalNumber("G_PC_LEVEL") - 2 + Random(5), 140);
	}
	CreateItemOnObject(sItemName, oContainer, 1, 0);
}