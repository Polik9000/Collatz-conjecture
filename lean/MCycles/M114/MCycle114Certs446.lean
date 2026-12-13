import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1780..1783
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1780 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1780 = true := by
  decide +kernel

theorem certs114_1781 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1781 = true := by
  decide +kernel

theorem certs114_1782 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1782 = true := by
  decide +kernel

theorem certs114_1783 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1783 = true := by
  decide +kernel

end Collatz
