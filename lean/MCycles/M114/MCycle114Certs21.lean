import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 80..83
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_80 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_80 = true := by
  decide +kernel

theorem certs114_81 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_81 = true := by
  decide +kernel

theorem certs114_82 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_82 = true := by
  decide +kernel

theorem certs114_83 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_83 = true := by
  decide +kernel

end Collatz
