import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1940..1943
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1940 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1940 = true := by
  decide +kernel

theorem certs114_1941 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1941 = true := by
  decide +kernel

theorem certs114_1942 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1942 = true := by
  decide +kernel

theorem certs114_1943 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1943 = true := by
  decide +kernel

end Collatz
