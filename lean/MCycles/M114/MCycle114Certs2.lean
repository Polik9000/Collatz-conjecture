import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 4..7
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_4 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_4 = true := by
  decide +kernel

theorem certs114_5 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_5 = true := by
  decide +kernel

theorem certs114_6 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_6 = true := by
  decide +kernel

theorem certs114_7 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_7 = true := by
  decide +kernel

end Collatz
