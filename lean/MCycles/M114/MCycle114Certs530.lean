import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2116..2119
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2116 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2116 = true := by
  decide +kernel

theorem certs114_2117 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2117 = true := by
  decide +kernel

theorem certs114_2118 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2118 = true := by
  decide +kernel

theorem certs114_2119 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2119 = true := by
  decide +kernel

end Collatz
