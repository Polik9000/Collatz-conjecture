import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2436..2439
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2436 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2436 = true := by
  decide +kernel

theorem certs114_2437 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2437 = true := by
  decide +kernel

theorem certs114_2438 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2438 = true := by
  decide +kernel

theorem certs114_2439 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2439 = true := by
  decide +kernel

end Collatz
