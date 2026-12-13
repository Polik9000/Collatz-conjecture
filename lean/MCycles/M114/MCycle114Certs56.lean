import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 220..223
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_220 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_220 = true := by
  decide +kernel

theorem certs114_221 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_221 = true := by
  decide +kernel

theorem certs114_222 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_222 = true := by
  decide +kernel

theorem certs114_223 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_223 = true := by
  decide +kernel

end Collatz
