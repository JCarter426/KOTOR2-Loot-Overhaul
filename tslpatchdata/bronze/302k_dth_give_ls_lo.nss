#include "k_inc_switch"
#include "k_inc_treas_k2"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	if (GetJournalEntry("InterGRU") > 0) {
		if (GetJournalEntry("InterGRU") == 40) {
			AddJournalQuestEntry("InterGRU", 55, TRUE);
		}
		else {
			AddJournalQuestEntry("InterGRU", 45, TRUE);
		}
		GivePlotXP("Nar_Shaddaa_Plot_Base_XP", 50);
	}
	int i = 1;
	string sItemPrefix = "lspart0";
	string sItemName;
	string sParam = GetScriptStringParameter();
	object oItem = OBJECT_SELF;
	object oLeader;
	if (sParam != "") {
		oLeader = GetObjectByTag(sParam, 0);
	}
	else {
		oLeader = GetPartyLeader();
	}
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
	CreateItemOnObject(sItemName, oLeader, 1, 0);
}