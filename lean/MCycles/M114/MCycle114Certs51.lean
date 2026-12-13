import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 200..203
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_200 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_200 = true := by
  decide +kernel

theorem certs114_201 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_201 = true := by
  decide +kernel

theorem certs114_202 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_202 = true := by
  decide +kernel

theorem certs114_203 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_203 = true := by
  decide +kernel

end Collatz
