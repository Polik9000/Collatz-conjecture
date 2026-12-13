import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1972..1975
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1972 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1972 = true := by
  decide +kernel

theorem certs114_1973 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1973 = true := by
  decide +kernel

theorem certs114_1974 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1974 = true := by
  decide +kernel

theorem certs114_1975 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1975 = true := by
  decide +kernel

end Collatz
