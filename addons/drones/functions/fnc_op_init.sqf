#include "..\script_component.hpp"

params ["_unit"];

private _eh = _unit getVariable [QGVAR(pfh), -1];
if (_eh != -1) exitWith {};

private _eh = [{ _this call FUNC(op_pfh) }, 5, [_unit]] call CBA_fnc_addPerFrameHandler;
_unit setVariable [QGVAR(pfh), _eh];
