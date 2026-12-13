import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1856..1859
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1856 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1856 = true := by
  decide +kernel

theorem certs114_1857 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1857 = true := by
  decide +kernel

theorem certs114_1858 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1858 = true := by
  decide +kernel

theorem certs114_1859 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1859 = true := by
  decide +kernel

end Collatz
