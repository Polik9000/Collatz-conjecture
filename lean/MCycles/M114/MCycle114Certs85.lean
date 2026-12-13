import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 336..339
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_336 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_336 = true := by
  decide +kernel

theorem certs114_337 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_337 = true := by
  decide +kernel

theorem certs114_338 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_338 = true := by
  decide +kernel

theorem certs114_339 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_339 = true := by
  decide +kernel

end Collatz
