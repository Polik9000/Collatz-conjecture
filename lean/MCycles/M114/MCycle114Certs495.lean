import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1976..1979
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1976 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1976 = true := by
  decide +kernel

theorem certs114_1977 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1977 = true := by
  decide +kernel

theorem certs114_1978 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1978 = true := by
  decide +kernel

theorem certs114_1979 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1979 = true := by
  decide +kernel

end Collatz
