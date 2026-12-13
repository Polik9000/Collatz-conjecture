import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2132..2135
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2132 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2132 = true := by
  decide +kernel

theorem certs114_2133 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2133 = true := by
  decide +kernel

theorem certs114_2134 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2134 = true := by
  decide +kernel

theorem certs114_2135 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2135 = true := by
  decide +kernel

end Collatz
