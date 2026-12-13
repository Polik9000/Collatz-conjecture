import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 248..251
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_248 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_248 = true := by
  decide +kernel

theorem certs114_249 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_249 = true := by
  decide +kernel

theorem certs114_250 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_250 = true := by
  decide +kernel

theorem certs114_251 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_251 = true := by
  decide +kernel

end Collatz
