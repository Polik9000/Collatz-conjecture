import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1792..1795
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1792 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1792 = true := by
  decide +kernel

theorem certs114_1793 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1793 = true := by
  decide +kernel

theorem certs114_1794 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1794 = true := by
  decide +kernel

theorem certs114_1795 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1795 = true := by
  decide +kernel

end Collatz
