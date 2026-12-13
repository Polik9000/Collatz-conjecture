import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2208..2211
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2208 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2208 = true := by
  decide +kernel

theorem certs114_2209 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2209 = true := by
  decide +kernel

theorem certs114_2210 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2210 = true := by
  decide +kernel

theorem certs114_2211 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2211 = true := by
  decide +kernel

end Collatz
