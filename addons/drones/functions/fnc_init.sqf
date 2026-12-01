#include "..\script_component.hpp"

params ["_unit"];

if (_unit isKindOf "CAManBase") exitWith {
    private _config = configOf _unit;
    private _isOp = getNumber (_config >> QGVAR(isOperator)) == 1;
    if (!_isOp) exitWith {};
    [_unit] call FUNC(op_init);
};

if (unitIsUAV _unit) exitWith {
    [_unit] call FUNC(uav_init);
};
