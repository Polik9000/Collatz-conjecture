import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1880..1883
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1880 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1880 = true := by
  decide +kernel

theorem certs114_1881 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1881 = true := by
  decide +kernel

theorem certs114_1882 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1882 = true := by
  decide +kernel

theorem certs114_1883 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1883 = true := by
  decide +kernel

end Collatz
