import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 24..27
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_24 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_24 = true := by
  decide +kernel

theorem certs114_25 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_25 = true := by
  decide +kernel

theorem certs114_26 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_26 = true := by
  decide +kernel

theorem certs114_27 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_27 = true := by
  decide +kernel

end Collatz
