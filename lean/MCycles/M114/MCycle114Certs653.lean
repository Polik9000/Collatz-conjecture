import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2608..2611
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2608 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2608 = true := by
  decide +kernel

theorem certs114_2609 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2609 = true := by
  decide +kernel

theorem certs114_2610 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2610 = true := by
  decide +kernel

theorem certs114_2611 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2611 = true := by
  decide +kernel

end Collatz
