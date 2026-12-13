import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1892..1895
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1892 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1892 = true := by
  decide +kernel

theorem certs114_1893 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1893 = true := by
  decide +kernel

theorem certs114_1894 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1894 = true := by
  decide +kernel

theorem certs114_1895 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1895 = true := by
  decide +kernel

end Collatz
