import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 12..15
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_12 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_12 = true := by
  decide +kernel

theorem certs114_13 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_13 = true := by
  decide +kernel

theorem certs114_14 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_14 = true := by
  decide +kernel

theorem certs114_15 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_15 = true := by
  decide +kernel

end Collatz
