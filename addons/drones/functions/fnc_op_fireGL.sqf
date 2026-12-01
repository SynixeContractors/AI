#include "..\script_component.hpp"

params ["_unit", "_round"];

if !(local _unit) exitWith {
    _this remoteExecCall [QFUNC(op_fireGL), [_unit]];
};

private _magazines = magazines _unit;

if !(_round in _magazines) exitWith {
    false
};

private _muzzles = _unit weaponsInfo [""];
private _compatibleMuzzle = _muzzles findIf {_round in compatibleMagazines [_x#2,_x#3]};
if (_compatibleMuzzle == -1) exitWith {
    false
};

_unit selectWeapon [_muzzles#_compatibleMuzzle#2,_muzzles#_compatibleMuzzle#3,_muzzles#_compatibleMuzzle#4];

private _dummyTarget = createVehicleLocal ["Land_Photos_V1_F",[0,0,0],[],0,"CAN_COLLIDE"];
_dummyTarget enableSimulation false;
_dummyTarget hideObject true;
_dummyTarget setPosWorld (_unit modelToWorldWorld [0,10,7]);

_unit disableAI "MOVE";

[_unit, _dummyTarget, _round, _muzzles#_compatibleMuzzle#3, call {
    private _weapon = (_muzzles#_compatibleMuzzle#2);
    getNumber (configFile >> "CfgWeapons" >> _weapon >> "type")
}] spawn {
    params ["_unit", "_dummyTarget", "_round", "_weapon", "_weaponType"];

    _unit playMove (switch (_weaponType) do {
        case 1: {"AmovPercMstpSrasWrflDnon"};
        case 2: {"AmovPercMstpSrasWpstDnon"};
        default {"AmovPercMstpSrasWlnrDnon"};
    });

    _unit reload [_weapon, _round];

    private _timeNow = time;
    waitUntil {
        _unit reveal [_dummyTarget,4];
        _unit doTarget _dummyTarget;
        sleep 0.03;

        private _weaponDirection = (_unit weaponDirection currentWeapon _unit);
        (
            (atan (_weaponDirection#2)) > 10 &&
            (gestureState _unit == "<none>") &&
            { getNumber (configFile >> "CfgMovesMaleSdr" >> "States" >> animationState _unit >> "disableWeapons") == 0 }
        ) || (time - _timeNow > 5)
    };

    if (time - _timeNow > 5) exitWith {
        _unit enableAI "MOVE";
        deleteVehicle _dummyTarget;
        _unit doWatch objNull;
    };

    sleep 0.4;

    waitUntil {(_unit weaponState _weapon)#6 == 0};
    sleep 0.2;
    [_unit,_weapon] call BIS_fnc_fire;
    [_unit,"lxRF_RC40_deploy_fired",{
        params ["_rc40","_unit"];
        [_unit,"lxRF_RC40_deploy_fired",_thisScriptedEventHandler] call BIS_fnc_removeScriptedEventHandler;
        _rc40 setVariable [QGVAR(operator), _unit, true];
        private _drones = _unit getVariable [QGVAR(drones), []];
        _drones pushBack _rc40;
        _unit setVariable [QGVAR(drones), _drones, true];
    }] call BIS_fnc_addScriptedEventHandler;
    sleep 0.7;
    _unit enableAI "MOVE";
    deleteVehicle _dummyTarget;
    _unit doWatch objNull;
};

true
