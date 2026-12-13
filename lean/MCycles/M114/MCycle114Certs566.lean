import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2260..2263
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2260 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2260 = true := by
  decide +kernel

theorem certs114_2261 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2261 = true := by
  decide +kernel

theorem certs114_2262 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2262 = true := by
  decide +kernel

theorem certs114_2263 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2263 = true := by
  decide +kernel

end Collatz
