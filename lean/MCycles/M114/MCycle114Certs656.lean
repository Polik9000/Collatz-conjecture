import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2620..2623
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2620 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2620 = true := by
  decide +kernel

theorem certs114_2621 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2621 = true := by
  decide +kernel

theorem certs114_2622 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2622 = true := by
  decide +kernel

theorem certs114_2623 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2623 = true := by
  decide +kernel

end Collatz
