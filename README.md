# Steady heat conduction through layers

Find temperature and heat flux through a wall or film stack with internal heating and cooled or fixed-temperature faces.

![Output of the example](example.png)

## Background

Absorbed light or current heats a device, and the heat must leave through several layers. The finite-volume method balances the heat entering and leaving each small cell, so energy is conserved exactly even where the conductivity jumps.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

Each layer is one row: thickness, conductivity, heat source. The example solves a three-layer furnace wall and an internally heated plate.

## Files

| File | Content |
|---|---|
| `example.png` | figure made by the example |
| `heat_fvm_1d.m` | Steady 1D heat conduction through layers, finite-volume method. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
[x,T,q] = heat_fvm_1d(layers,left,right,ncell)
  HEAT_FVM_1D  Steady 1D heat conduction through layers, finite-volume method.
     layers  [thickness (m), conductivity (W/m/K), volumetric heating (W/m^3)]
     left, right boundary: struct('T',value) fixed surface temperature, or
                           struct('T',fluid temperature,'h',W/m^2/K) convection
     ncell   cells per layer (default 50)
     x, T    surface and cell-centre positions and temperatures
     q       heat flux (W/m^2, +x direction) through the [left right] surfaces
```

## Checks

Thermal-resistance solution of the wall (1e-10); parabolic profile of the heated plate; energy balance with buried sources.

## Limits

Steady state, one dimension, constant conductivity in each layer.

## Origin

- Author: G. Alagappan
- Original codes: 2020-10-05 to 2020-10-18
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2020-10-05 to 2020-10-18; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- G. Alagappan and S. T. Lim, "On-chip Optical Power Limiter for Quantum Communication", Advanced Quantum Technologies 2300119 (2024). https://doi.org/10.1002/qute.202300119

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
