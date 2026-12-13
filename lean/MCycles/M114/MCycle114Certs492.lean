import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1964..1967
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1964 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1964 = true := by
  decide +kernel

theorem certs114_1965 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1965 = true := by
  decide +kernel

theorem certs114_1966 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1966 = true := by
  decide +kernel

theorem certs114_1967 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1967 = true := by
  decide +kernel

end Collatz
