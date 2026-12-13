import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 28..31
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_28 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_28 = true := by
  decide +kernel

theorem certs114_29 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_29 = true := by
  decide +kernel

theorem certs114_30 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_30 = true := by
  decide +kernel

theorem certs114_31 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_31 = true := by
  decide +kernel

end Collatz
