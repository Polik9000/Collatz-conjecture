import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1200..1203
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1200 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1200 = true := by
  decide +kernel

theorem certs114_1201 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1201 = true := by
  decide +kernel

theorem certs114_1202 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1202 = true := by
  decide +kernel

theorem certs114_1203 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1203 = true := by
  decide +kernel

end Collatz
