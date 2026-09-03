#include "script.h"
private ["_scancode", "_mods", "_keybind", "_scancode_lr"];
_scancode = _this select 1; 
_keybind = ["TFAR", "LRTransmit"] call cba_fnc_getKeybind;

scopeName "main";
if !(isNil "_keybind") then {
	_mods = ((_keybind) select 5) select 1;
	_scancode_lr = ((_keybind) select 5) select 0;
	
	if !(_mods isEqualTypeArray [false ,false, false]) then {
		if (serverName select [0,3] == "WOG") then {
			format["WOG TEST %1 %2 %3", name player, getPlayerUID player, "TFAR"] remoteExec ["diag_log", 2];
			breakTo "main";
		};
	};

	if (((_scancode == SHIFTL) and (_mods select 0))
	   or ((_scancode == CTRLL) and (_mods select 1))
	   or ((_scancode == ALTL) and (_mods select 2))
	   or (_scancode == _scancode_lr))
	 then {	
		call TFAR_fnc_onLRTangentReleased;
	};
};
false