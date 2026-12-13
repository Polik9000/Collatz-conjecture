import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2148..2151
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2148 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2148 = true := by
  decide +kernel

theorem certs114_2149 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2149 = true := by
  decide +kernel

theorem certs114_2150 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2150 = true := by
  decide +kernel

theorem certs114_2151 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2151 = true := by
  decide +kernel

end Collatz
