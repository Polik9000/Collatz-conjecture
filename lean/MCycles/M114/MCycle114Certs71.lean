import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 280..283
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_280 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_280 = true := by
  decide +kernel

theorem certs114_281 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_281 = true := by
  decide +kernel

theorem certs114_282 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_282 = true := by
  decide +kernel

theorem certs114_283 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_283 = true := by
  decide +kernel

end Collatz
