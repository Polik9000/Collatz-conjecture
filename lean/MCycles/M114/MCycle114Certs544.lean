import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2172..2175
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2172 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2172 = true := by
  decide +kernel

theorem certs114_2173 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2173 = true := by
  decide +kernel

theorem certs114_2174 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2174 = true := by
  decide +kernel

theorem certs114_2175 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2175 = true := by
  decide +kernel

end Collatz
