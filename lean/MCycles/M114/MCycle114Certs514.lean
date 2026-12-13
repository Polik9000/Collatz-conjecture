import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2052..2055
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2052 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2052 = true := by
  decide +kernel

theorem certs114_2053 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2053 = true := by
  decide +kernel

theorem certs114_2054 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2054 = true := by
  decide +kernel

theorem certs114_2055 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2055 = true := by
  decide +kernel

end Collatz
