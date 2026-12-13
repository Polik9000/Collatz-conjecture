import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2660..2663
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2660 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2660 = true := by
  decide +kernel

theorem certs114_2661 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2661 = true := by
  decide +kernel

theorem certs114_2662 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2662 = true := by
  decide +kernel

theorem certs114_2663 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2663 = true := by
  decide +kernel

end Collatz
