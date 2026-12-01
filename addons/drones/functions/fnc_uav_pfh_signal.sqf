#include "..\script_component.hpp"

params ["_args", "_handle"];
_args params ["_uav"];

if (isNull _uav || { !alive _uav }) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
};

private _operator = _uav getVariable [QGVAR(operator), objNull];
if (isNull _operator) exitWith {
    _uav setVariable [QGVAR(inactive), true];
};

private _mode = _uav getVariable ["arc_mode", "LOS"];
if (_mode != "LOS") exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
};

private _signal = call {
    // TODO: make this a func in arc
    private _operatorPos = getPosASL _operator;
    private _terminalOffset = (_operator selectionPosition "lwrist") select 0;
    _operatorPos set [2, (_operatorPos select 2) + _terminalOffset];

    private _uavPos = getPosASL _uav;
    _uavPos set [2, (_uavPos select 2) + 0.1];

    private _rf = [2400, 800, _uavPos, _operatorPos] call arc_signal_fnc_calc;
    private _Lb = _rf select 1;

    private _noiseFloor = -100;
    private _snr = _Lb - _noiseFloor;

    1 min (0 max (_snr / 30))
};

_uav setVariable [QGVAR(signal), _signal];
_uav setVariable [QGVAR(inactive), _signal <= 0.1];

[_uav, _signal] call arc_signal_fnc_adjust;
