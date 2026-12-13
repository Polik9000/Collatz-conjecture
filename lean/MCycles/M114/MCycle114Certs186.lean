import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 740..743
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_740 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_740 = true := by
  decide +kernel

theorem certs114_741 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_741 = true := by
  decide +kernel

theorem certs114_742 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_742 = true := by
  decide +kernel

theorem certs114_743 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_743 = true := by
  decide +kernel

end Collatz
