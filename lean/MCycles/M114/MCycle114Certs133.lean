import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 528..531
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_528 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_528 = true := by
  decide +kernel

theorem certs114_529 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_529 = true := by
  decide +kernel

theorem certs114_530 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_530 = true := by
  decide +kernel

theorem certs114_531 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_531 = true := by
  decide +kernel

end Collatz
