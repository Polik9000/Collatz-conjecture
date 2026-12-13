import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 160..163
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_160 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_160 = true := by
  decide +kernel

theorem certs114_161 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_161 = true := by
  decide +kernel

theorem certs114_162 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_162 = true := by
  decide +kernel

theorem certs114_163 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_163 = true := by
  decide +kernel

end Collatz
