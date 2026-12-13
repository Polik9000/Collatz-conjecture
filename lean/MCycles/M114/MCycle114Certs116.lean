import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 460..463
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_460 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_460 = true := by
  decide +kernel

theorem certs114_461 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_461 = true := by
  decide +kernel

theorem certs114_462 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_462 = true := by
  decide +kernel

theorem certs114_463 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_463 = true := by
  decide +kernel

end Collatz
