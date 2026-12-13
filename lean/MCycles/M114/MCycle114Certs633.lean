import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2528..2531
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2528 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2528 = true := by
  decide +kernel

theorem certs114_2529 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2529 = true := by
  decide +kernel

theorem certs114_2530 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2530 = true := by
  decide +kernel

theorem certs114_2531 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2531 = true := by
  decide +kernel

end Collatz
