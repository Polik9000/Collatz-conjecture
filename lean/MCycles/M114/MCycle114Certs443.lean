import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1768..1771
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1768 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1768 = true := by
  decide +kernel

theorem certs114_1769 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1769 = true := by
  decide +kernel

theorem certs114_1770 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1770 = true := by
  decide +kernel

theorem certs114_1771 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1771 = true := by
  decide +kernel

end Collatz
