import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1032..1035
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1032 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1032 = true := by
  decide +kernel

theorem certs114_1033 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1033 = true := by
  decide +kernel

theorem certs114_1034 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1034 = true := by
  decide +kernel

theorem certs114_1035 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1035 = true := by
  decide +kernel

end Collatz
