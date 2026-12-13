import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 680..683
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_680 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_680 = true := by
  decide +kernel

theorem certs114_681 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_681 = true := by
  decide +kernel

theorem certs114_682 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_682 = true := by
  decide +kernel

theorem certs114_683 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_683 = true := by
  decide +kernel

end Collatz
