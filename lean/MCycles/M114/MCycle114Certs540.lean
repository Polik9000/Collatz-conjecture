import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2156..2159
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2156 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2156 = true := by
  decide +kernel

theorem certs114_2157 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2157 = true := by
  decide +kernel

theorem certs114_2158 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2158 = true := by
  decide +kernel

theorem certs114_2159 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2159 = true := by
  decide +kernel

end Collatz
