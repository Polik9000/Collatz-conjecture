import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 128..131
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_128 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_128 = true := by
  decide +kernel

theorem certs114_129 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_129 = true := by
  decide +kernel

theorem certs114_130 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_130 = true := by
  decide +kernel

theorem certs114_131 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_131 = true := by
  decide +kernel

end Collatz
