import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2236..2239
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2236 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2236 = true := by
  decide +kernel

theorem certs114_2237 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2237 = true := by
  decide +kernel

theorem certs114_2238 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2238 = true := by
  decide +kernel

theorem certs114_2239 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2239 = true := by
  decide +kernel

end Collatz
