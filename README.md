# SystemVerilog SVA Protocol Checkers

![SystemVerilog](https://img.shields.io/badge/SystemVerilog-SVA-0F766E?style=for-the-badge)
![APB4](https://img.shields.io/badge/Protocol-APB4-0369A1?style=for-the-badge)
![Assertions](https://img.shields.io/badge/Assertions-Positive%20%2B%20Negative-DC2626?style=for-the-badge)

Reusable protocol assertions with small self-checking examples. The first checker targets APB4 transfer timing and control stability.

## Included Assertions

| Property | Intent |
| --- | --- |
| `penable_requires_psel` | Access phase cannot exist without slave selection |
| `setup_advances_to_access` | A setup phase must advance into an access phase |
| `control_stable_while_waiting` | Address and control must remain stable while `PREADY` is low |
| `control_known_when_selected` | Selected transfer controls cannot contain unknown values |

## Run With QuestaSim

Positive regression:

```tcl
cd sim
vsim -do run_positive.do
```

Intentional negative test:

```tcl
vsim -do run_negative.do
```

The negative test deliberately raises `PENABLE` while `PSEL` is low. It exists to demonstrate that the checker detects a protocol violation.

## Portfolio Context

The repository contains original public examples only. It is designed as a reviewable companion to:

- [APB4 UVM Lab](https://github.com/Nam24-dot/apb4-uvm-lab)
- [APB4 & AXI4 verification methodology](https://github.com/Nam24-dot/apb4-axi4-uvm-verification-portfolio)

