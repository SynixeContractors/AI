#include "..\script_component.hpp"

params ["_args", "_handle"];
_args params ["_unit"];

if (isNull _unit || { !alive _unit }) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
};

private _state = _unit getVariable [QGVAR(state), "IDLE"];

switch (_state) do {
    case "IDLE": {
        [_unit] call FUNC(op_decide);
    };
    case "EXIT": {
        [_unit] call FUNC(op_anim_exit);
    };
};
