import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1664..1667
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1664 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1664 = true := by
  decide +kernel

theorem certs114_1665 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1665 = true := by
  decide +kernel

theorem certs114_1666 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1666 = true := by
  decide +kernel

theorem certs114_1667 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1667 = true := by
  decide +kernel

end Collatz
