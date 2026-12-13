import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1644..1647
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1644 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1644 = true := by
  decide +kernel

theorem certs114_1645 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1645 = true := by
  decide +kernel

theorem certs114_1646 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1646 = true := by
  decide +kernel

theorem certs114_1647 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1647 = true := by
  decide +kernel

end Collatz
