import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2304..2307
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2304 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2304 = true := by
  decide +kernel

theorem certs114_2305 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2305 = true := by
  decide +kernel

theorem certs114_2306 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2306 = true := by
  decide +kernel

theorem certs114_2307 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2307 = true := by
  decide +kernel

end Collatz
