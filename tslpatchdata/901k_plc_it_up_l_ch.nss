#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	object oContainer = OBJECT_SELF;
	if (!GetLocalBoolean(oContainer, 57)) {
		int nItemQuantity = 1;
		SetGlobalNumber("000_RareItemChange", 100);
		PlaceTreasure(oContainer, nItemQuantity, 244);
	}
}