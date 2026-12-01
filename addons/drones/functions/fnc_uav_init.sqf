#include "..\script_component.hpp"

params ["_uav"];

[{ _this call FUNC(uav_pfh_signal) }, 10, [_uav]] call CBA_fnc_addPerFrameHandler;
