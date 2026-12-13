import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 20..23
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_20 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_20 = true := by
  decide +kernel

theorem certs114_21 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_21 = true := by
  decide +kernel

theorem certs114_22 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_22 = true := by
  decide +kernel

theorem certs114_23 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_23 = true := by
  decide +kernel

end Collatz
