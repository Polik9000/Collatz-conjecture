import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 120..123
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_120 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_120 = true := by
  decide +kernel

theorem certs114_121 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_121 = true := by
  decide +kernel

theorem certs114_122 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_122 = true := by
  decide +kernel

theorem certs114_123 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_123 = true := by
  decide +kernel

end Collatz
