import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 148..151
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_148 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_148 = true := by
  decide +kernel

theorem certs114_149 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_149 = true := by
  decide +kernel

theorem certs114_150 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_150 = true := by
  decide +kernel

theorem certs114_151 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_151 = true := by
  decide +kernel

end Collatz
