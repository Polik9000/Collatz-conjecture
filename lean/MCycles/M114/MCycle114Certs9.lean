import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 32..35
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_32 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_32 = true := by
  decide +kernel

theorem certs114_33 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_33 = true := by
  decide +kernel

theorem certs114_34 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_34 = true := by
  decide +kernel

theorem certs114_35 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_35 = true := by
  decide +kernel

end Collatz
