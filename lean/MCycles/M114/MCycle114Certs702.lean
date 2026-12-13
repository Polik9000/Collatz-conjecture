import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2804..2807
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2804 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2804 = true := by
  decide +kernel

theorem certs114_2805 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2805 = true := by
  decide +kernel

theorem certs114_2806 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2806 = true := by
  decide +kernel

theorem certs114_2807 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2807 = true := by
  decide +kernel

end Collatz
