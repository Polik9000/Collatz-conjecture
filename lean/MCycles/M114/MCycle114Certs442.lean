import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1764..1767
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1764 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1764 = true := by
  decide +kernel

theorem certs114_1765 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1765 = true := by
  decide +kernel

theorem certs114_1766 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1766 = true := by
  decide +kernel

theorem certs114_1767 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1767 = true := by
  decide +kernel

end Collatz
