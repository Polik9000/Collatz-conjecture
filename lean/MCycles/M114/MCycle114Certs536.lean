import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2140..2143
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2140 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2140 = true := by
  decide +kernel

theorem certs114_2141 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2141 = true := by
  decide +kernel

theorem certs114_2142 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2142 = true := by
  decide +kernel

theorem certs114_2143 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2143 = true := by
  decide +kernel

end Collatz
