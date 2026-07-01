# AegisSense

> **Reusable Ultra-Low-Power Sensor Processing ASIC IP**
>
> Complete RTL-to-GDSII implementation using **SystemVerilog**, **Yosys**, and **OpenROAD**.

---

## Overview

AegisSense is a modular digital ASIC platform for ultra-low-power edge sensing applications.

The project demonstrates the complete digital ASIC implementation flow from RTL design to GDSII generation using open-source EDA tools.

### Highlights

- Modular RTL Architecture
- APB3 Peripheral Interface
- Sensor Processing Pipeline
- Event Detection Engine
- Adaptive Threshold Logic
- Feature Extraction
- Complete RTL-to-GDSII Flow
- Physical Design using OpenROAD

---

## ASIC Design Flow

```
Specification
      │
      ▼
RTL Design (SystemVerilog)
      │
      ▼
Functional Verification
      │
      ▼
Logic Synthesis (Yosys)
      │
      ▼
Floorplanning
      │
      ▼
Placement
      │
      ▼
Clock Tree Synthesis
      │
      ▼
Routing
      │
      ▼
Signoff Reports
      │
      ▼
GDSII Tapeout
```

---

## Project Structure

```text
AegisSense/
├── rtl/
├── tb/
├── synthesis/
├── openroad/
├── portfolio/
│   ├── images/
│   ├── reports/
│   ├── tapeout/
│   └── docs/
├── constraints/
└── docs/
```

---

## Physical Design Gallery

### Final Chip Layout

![Final Layout](portfolio/images/final_all.webp)

---

### Placement

![Placement](portfolio/images/final_placement.webp)

---

### Routing

![Routing](portfolio/images/final_routing.webp)

---

### Congestion

![Congestion](portfolio/images/final_congestion.webp)

---

### IR Drop

![IR Drop](portfolio/images/final_ir_drop.webp)

---

### Clock Tree

![CTS](portfolio/images/cts_clk.webp)
