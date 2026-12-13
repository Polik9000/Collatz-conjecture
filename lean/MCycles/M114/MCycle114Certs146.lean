import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 580..583
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_580 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_580 = true := by
  decide +kernel

theorem certs114_581 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_581 = true := by
  decide +kernel

theorem certs114_582 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_582 = true := by
  decide +kernel

theorem certs114_583 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_583 = true := by
  decide +kernel

end Collatz
