import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 264..267
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_264 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_264 = true := by
  decide +kernel

theorem certs114_265 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_265 = true := by
  decide +kernel

theorem certs114_266 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_266 = true := by
  decide +kernel

theorem certs114_267 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_267 = true := by
  decide +kernel

end Collatz
