import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1968..1971
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1968 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1968 = true := by
  decide +kernel

theorem certs114_1969 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1969 = true := by
  decide +kernel

theorem certs114_1970 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1970 = true := by
  decide +kernel

theorem certs114_1971 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1971 = true := by
  decide +kernel

end Collatz
