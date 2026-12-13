import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1888..1891
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1888 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1888 = true := by
  decide +kernel

theorem certs114_1889 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1889 = true := by
  decide +kernel

theorem certs114_1890 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1890 = true := by
  decide +kernel

theorem certs114_1891 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1891 = true := by
  decide +kernel

end Collatz
