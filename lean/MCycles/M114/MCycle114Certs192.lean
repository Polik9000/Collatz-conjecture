import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 764..767
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_764 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_764 = true := by
  decide +kernel

theorem certs114_765 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_765 = true := by
  decide +kernel

theorem certs114_766 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_766 = true := by
  decide +kernel

theorem certs114_767 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_767 = true := by
  decide +kernel

end Collatz
