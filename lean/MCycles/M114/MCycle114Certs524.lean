import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2092..2095
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2092 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2092 = true := by
  decide +kernel

theorem certs114_2093 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2093 = true := by
  decide +kernel

theorem certs114_2094 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2094 = true := by
  decide +kernel

theorem certs114_2095 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2095 = true := by
  decide +kernel

end Collatz
