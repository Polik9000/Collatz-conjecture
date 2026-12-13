import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2676..2679
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2676 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2676 = true := by
  decide +kernel

theorem certs114_2677 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2677 = true := by
  decide +kernel

theorem certs114_2678 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2678 = true := by
  decide +kernel

theorem certs114_2679 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2679 = true := by
  decide +kernel

end Collatz
