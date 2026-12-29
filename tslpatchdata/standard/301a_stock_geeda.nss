#include "k_inc_treas_k2"

void main() {
	if ((GetGlobalNumber("301NAR_Geeda_Planets") == 0)) {
		SetGlobalNumber("301NAR_Geeda_Planets", 1);
	}
	int nGlobal = GetGlobalNumber("301NAR_Geeda_Planets");
	object oStore = GetObjectByTag("GeedaStore");
	if (GetGlobalNumber("301NAR_Geeda_Stock") + 1 == nGlobal) {
		IncrementGlobalNumber("301NAR_Geeda_Stock", 1);
		switch (nGlobal) {
		case 2:
			CreateItemOnObject("a_light_x08", oStore, 1, 0);
			CreateItemOnObject("a_medium_07", oStore, 1, 0);
			CreateItemOnObject("a_heavy_06", oStore, 1, 0);
			CreateItemOnObject("a_robe_07", oStore, 1, 0);
			CreateItemOnObject("a_belt_17", oStore, 1, 0);
			CreateItemOnObject("a_helm_13", oStore, 1, 0);
			CreateItemOnObject("a_helm_16", oStore, 1, 0);
			CreateItemOnObject("u_l_crys_13", oStore, 1, 0);
			CreateItemOnObject("u_l_colo_07", oStore, 1, 0);
			break;
		case 3:
			CreateItemOnObject("a_light_12", oStore, 1, 0);
			CreateItemOnObject("a_heavy_09", oStore, 1, 0);
			CreateItemOnObject("a_robe_19", oStore, 1, 0);
			CreateItemOnObject("a_band_x01", oStore, 1, 0);
			CreateItemOnObject("u_l_crys_19", oStore, 1, 0);
			CreateItemOnObject("u_l_crys_22", oStore, 1, 0);
			CreateItemOnObject("u_l_colo_09", oStore, 1, 0);
			CreateItemOnObject("hkpart05", oStore, 1, 0);
			break;
		}
	}
	else if (GetGlobalNumber("301NAR_Geeda_Stock") + 2 == nGlobal) {
		IncrementGlobalNumber("301NAR_Geeda_Stock", 2);
		CreateItemOnObject("a_light_x08", oStore, 1, 0);
		CreateItemOnObject("a_medium_07", oStore, 1, 0);
		CreateItemOnObject("a_heavy_06", oStore, 1, 0);
		CreateItemOnObject("a_robe_07", oStore, 1, 0);
		CreateItemOnObject("a_belt_17", oStore, 1, 0);
		CreateItemOnObject("a_helm_13", oStore, 1, 0);
		CreateItemOnObject("a_helm_16", oStore, 1, 0);
		CreateItemOnObject("u_l_crys_13", oStore, 1, 0);
		CreateItemOnObject("a_light_12", oStore, 1, 0);
		CreateItemOnObject("a_heavy_09", oStore, 1, 0);
		CreateItemOnObject("a_robe_19", oStore, 1, 0);
		CreateItemOnObject("a_band_x01", oStore, 1, 0);
		CreateItemOnObject("u_l_crys_19", oStore, 1, 0);
		CreateItemOnObject("u_l_crys_22", oStore, 1, 0);
		CreateItemOnObject("hkpart05", oStore, 1, 0);
		CreateItemOnObject("u_l_colo_07", oStore, 1, 0);
		CreateItemOnObject("u_l_colo_09", oStore, 1, 0);
		// Jedi Robe
		int nCategoryMask = 0x00000001;
		PlaceTreasureUnique(oStore, 1, nCategoryMask);
	}
}