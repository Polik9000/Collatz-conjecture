import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2136..2139
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2136 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2136 = true := by
  decide +kernel

theorem certs114_2137 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2137 = true := by
  decide +kernel

theorem certs114_2138 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2138 = true := by
  decide +kernel

theorem certs114_2139 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2139 = true := by
  decide +kernel

end Collatz
