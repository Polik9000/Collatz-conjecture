import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2404..2407
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2404 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2404 = true := by
  decide +kernel

theorem certs114_2405 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2405 = true := by
  decide +kernel

theorem certs114_2406 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2406 = true := by
  decide +kernel

theorem certs114_2407 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2407 = true := by
  decide +kernel

end Collatz
