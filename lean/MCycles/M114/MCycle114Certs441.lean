import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1760..1763
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1760 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1760 = true := by
  decide +kernel

theorem certs114_1761 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1761 = true := by
  decide +kernel

theorem certs114_1762 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1762 = true := by
  decide +kernel

theorem certs114_1763 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1763 = true := by
  decide +kernel

end Collatz
