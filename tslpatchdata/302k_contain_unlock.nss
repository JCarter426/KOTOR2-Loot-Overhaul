#include "k_inc_treas_k2"

void main() {
	object oContainer = OBJECT_SELF;
	if (!GetLocalBoolean(oContainer, 55)) {
		SetLocalBoolean(oContainer, 55, TRUE);
		PlaceTreasureDisposable(oContainer, 1, 920);
	}
}