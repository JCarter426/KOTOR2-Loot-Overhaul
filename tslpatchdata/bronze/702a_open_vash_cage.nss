#include "k_inc_treas_k2"

void main() {
	object oContainer = GetObjectByTag("cage_jedi", 0);
	if (!GetLocalBoolean(oContainer, 40)) {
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
		
		// Jedi Robe, Jedi Gear
		int nCategoryMask = 0x00000005;
		struct tTreasureGlobals state = GetTreasureGlobals();
		if (ShouldUniqueTreasureDrop(state)) {
			PlaceTreasureUnique(oContainer, 1, nCategoryMask);
		}
	}
}