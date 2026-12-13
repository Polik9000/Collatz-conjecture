import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1684..1687
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1684 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1684 = true := by
  decide +kernel

theorem certs114_1685 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1685 = true := by
  decide +kernel

theorem certs114_1686 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1686 = true := by
  decide +kernel

theorem certs114_1687 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1687 = true := by
  decide +kernel

end Collatz
