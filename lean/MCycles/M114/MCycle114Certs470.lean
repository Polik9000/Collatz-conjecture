import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1876..1879
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1876 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1876 = true := by
  decide +kernel

theorem certs114_1877 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1877 = true := by
  decide +kernel

theorem certs114_1878 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1878 = true := by
  decide +kernel

theorem certs114_1879 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1879 = true := by
  decide +kernel

end Collatz
