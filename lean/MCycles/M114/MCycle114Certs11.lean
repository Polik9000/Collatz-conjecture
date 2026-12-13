import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 40..43
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_40 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_40 = true := by
  decide +kernel

theorem certs114_41 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_41 = true := by
  decide +kernel

theorem certs114_42 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_42 = true := by
  decide +kernel

theorem certs114_43 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_43 = true := by
  decide +kernel

end Collatz
