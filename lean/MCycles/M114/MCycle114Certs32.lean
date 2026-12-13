import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 124..127
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_124 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_124 = true := by
  decide +kernel

theorem certs114_125 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_125 = true := by
  decide +kernel

theorem certs114_126 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_126 = true := by
  decide +kernel

theorem certs114_127 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_127 = true := by
  decide +kernel

end Collatz
