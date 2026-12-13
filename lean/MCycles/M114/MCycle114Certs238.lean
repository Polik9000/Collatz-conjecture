import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 948..951
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_948 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_948 = true := by
  decide +kernel

theorem certs114_949 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_949 = true := by
  decide +kernel

theorem certs114_950 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_950 = true := by
  decide +kernel

theorem certs114_951 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_951 = true := by
  decide +kernel

end Collatz
