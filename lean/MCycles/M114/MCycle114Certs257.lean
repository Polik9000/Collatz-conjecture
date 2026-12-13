import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1024..1027
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1024 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1024 = true := by
  decide +kernel

theorem certs114_1025 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1025 = true := by
  decide +kernel

theorem certs114_1026 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1026 = true := by
  decide +kernel

theorem certs114_1027 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1027 = true := by
  decide +kernel

end Collatz
