import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1732..1735
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1732 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1732 = true := by
  decide +kernel

theorem certs114_1733 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1733 = true := by
  decide +kernel

theorem certs114_1734 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1734 = true := by
  decide +kernel

theorem certs114_1735 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1735 = true := by
  decide +kernel

end Collatz
