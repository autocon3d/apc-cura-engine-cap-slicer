# 🧠 SKILL.md: CuraEngine Spacepath Core Playbook

This document defines the mathematical models, algorithmic blueprints, and structural constraints for the headless concrete slicing pipeline. While the project is currently frozen in **Vanilla Baseline Phase** (per `CLAUDE.md`), these playbooks dictate all downstream code modifications.

---

## 📐 SKILL_GEOMETRY_NORMALIZATION_AND_INSET

### 1. Physical Mechanics & Spatial Grounding
Unlike desktop plastics, wet concrete aggregates flow under gravity and self-weight immediately following extrusion. Layer-height calculation must compensate for hydrostatic settling (slump).
* **Base Grounding:** Axis alignment must lock the primary layer ($Z_0$) to a rigid global origin plane ($Z_{g} = h_{layer} \cdot 0.5$) to prevent structural base-shearing.
* **Bead Profile Modelling:** Wet concrete lines form an elliptical cross-section rather than rectangular. The overlapping layer cross-section area $A$ is calculated as:
  $$A = w \cdot h - \left(5 - \frac{\pi}{4}\right) \cdot h^2$$
  Where $w$ is the target extrusion width (`wall_line_width_0`) and $h$ is the layer height (`layer_height`).

### 2. Micro-Insets and Boundary Constraints
To maintain exact physical building footprints, path offsets must be executed using exact spatial vector calculations via the native `Clipper` engine layout.
* **Primary Inset Vector Calculations:** $$d_{\text{offset}} = \frac{w}{2} + \delta_{\text{inset}}$$
  Where $\delta_{\text{inset}}$ is the micro-inset optimization constant to handle aggregate expansion.
* **Safety Thresholds:** Any geometry with narrow voids less than $2 \cdot d_{\text{offset}}$ must be collapsed to a single centerline string via a Medial Axis Transform (MAT) to eliminate overlapping toolpaths that trigger pressure spikes in the pump stator.

---

## 📊 SKILL_PARAMETRIC_FITTING_AND_EXPORT

### 1. Continuous Volumetric Material Serialization
Concrete pumps rely on a continuous volumetric feed rate. Toolpath generation must strip all non-kinematic desktop commands (`M104`, `M106`, `M109`, `G28`) and emit a clean stream of discrete Cartesian coordinates bound to a uniform system feedrate ($F$).

* **Volumetric Flow Equation ($Q$):**
  $$Q = A \cdot v_{\text{print}}$$
  Where $A$ is the elliptical layer cross-section and $v_{\text{print}}$ is the velocity constraint locked uniformly at $50.0\text{ mm/s}$ (`F3000`).
* **Linear Scaling Vector Schema ($E$):** The output extrusion parameter $E$ maps strictly to raw cumulative linear distance traveled along the toolpath matrix:
  $$E_{n} = E_{n-1} + \sqrt{(X_n - X_{n-1})^2 + (Y_n - Y_{n-1})^2 + (Z_n - Z_{n-1})^2}$$

### 2. Output Compilation Format
All log traces and system diagnostics injected into CuraEngine's pipeline must bypass standard C++23 native `std::print` primitives due to local compiler toolchain limitations. Instead, pass output tracking metrics strictly using formatted stream boundaries:
```cpp
// Correct MinGW local boundary compliance template:
std::cout << std::format("[SPACEPATH:LOG] Coordinates Generated: X={:.3f}, Y={:.3f}\n", x_coord, y_coord);