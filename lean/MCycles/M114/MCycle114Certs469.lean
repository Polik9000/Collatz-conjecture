import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1872..1875
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1872 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1872 = true := by
  decide +kernel

theorem certs114_1873 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1873 = true := by
  decide +kernel

theorem certs114_1874 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1874 = true := by
  decide +kernel

theorem certs114_1875 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1875 = true := by
  decide +kernel

end Collatz
