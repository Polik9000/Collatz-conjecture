import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2216..2219
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2216 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2216 = true := by
  decide +kernel

theorem certs114_2217 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2217 = true := by
  decide +kernel

theorem certs114_2218 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2218 = true := by
  decide +kernel

theorem certs114_2219 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2219 = true := by
  decide +kernel

end Collatz
