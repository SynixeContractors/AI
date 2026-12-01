#include "..\script_component.hpp"

params ["_unit"];

_unit setUnitPos "MIDDLE";
_unit spawn {
    sleep 1;
    _this disableAI "ALL";
    _this playAction "Gear";
    // TODO attach terminal
};
