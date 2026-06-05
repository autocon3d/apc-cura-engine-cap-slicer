# 📐 CLAUDE.md: CuraEngine Spacepath Core (Headless Engine)

## 🛠️ Build, Toolchain & Validation Commands
* **Toolchain Environment:** CLion bundled MinGW GCC + Ninja (Windows Localhost x64).
* **Compiler Output Constraints:** System output strings must utilize `std::cout << std::format(...)` wrappers. Do not use native C++23 `std::print` primitives due to local MinGW compilation boundaries.
* **Configure Project:** `cmake -B cmake-build-debug -G Ninja -DCMAKE_BUILD_TYPE=Debug`
* **Compile Project Targets:** `cmake --build cmake-build-debug -j 8`
* **Execute Slicer Verification CLI (Bare Spacepath Vector Mode):**
  `.\cmake-build-debug\CuraEngine.exe slice -v -j .\resources\definitions\fdmprinter.def.json -s center_object=true -j .\config.json -l .\model.stl -o output.gcode`

## 🔀 Workspace Git Operations
Automated workflow management scripts reside inside the `.\scripts\` directory. Execute branch transitions, rapid saves, and integration pipelines via your configured custom Git aliases:
* **Spawn Feature Trunk:** `git space-start [task-name]`
* **Workspace Snapshot:** `git space-save "[descriptive message]"`
* **Linear Rebase & Clean Merge:** `git space-merge [task-name]`

## 🧠 Core Architecture & Playbook Directives
* **Current Phase:** Vanilla Baseline Evaluation. Do not implement or divert into custom spline fitting, quintic solvers, or structural normalization pathing variations yet. Validate pure, unmodified engine spatial behavior out-of-the-box first.
* **G-code Output Philosophy:** The engine functions strictly as a discrete spatial coordinate/vector generator. Maintain zero plastic-extrusion boilerplate (`M104`, `M106`, `M109` suppressed). All kinetic profiles, uniform feedrate distributions ($F$), and post-processing/inverse kinematics are pushed down entirely to the physical industrial robot controller.
* **Playbook Reference overrides:** Once the baseline is validated, custom geometry math maps will be reactivated via `SKILL.md` guides (`SKILL_GEOMETRY_NORMALIZATION_AND_INSET`, `SKILL_PARAMETRIC_FITTING_AND_EXPORT`, `SKILL_ADVANCED_ALGORITHMIC_FALLBACKS`).