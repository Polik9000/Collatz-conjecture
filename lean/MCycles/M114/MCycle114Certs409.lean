import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1632..1635
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1632 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1632 = true := by
  decide +kernel

theorem certs114_1633 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1633 = true := by
  decide +kernel

theorem certs114_1634 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1634 = true := by
  decide +kernel

theorem certs114_1635 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1635 = true := by
  decide +kernel

end Collatz
