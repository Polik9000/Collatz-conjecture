import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 36..39
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_36 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_36 = true := by
  decide +kernel

theorem certs114_37 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_37 = true := by
  decide +kernel

theorem certs114_38 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_38 = true := by
  decide +kernel

theorem certs114_39 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_39 = true := by
  decide +kernel

end Collatz
