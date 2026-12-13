import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2024..2027
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2024 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2024 = true := by
  decide +kernel

theorem certs114_2025 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2025 = true := by
  decide +kernel

theorem certs114_2026 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2026 = true := by
  decide +kernel

theorem certs114_2027 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2027 = true := by
  decide +kernel

end Collatz
