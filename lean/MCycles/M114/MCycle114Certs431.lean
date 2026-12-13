import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1720..1723
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1720 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1720 = true := by
  decide +kernel

theorem certs114_1721 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1721 = true := by
  decide +kernel

theorem certs114_1722 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1722 = true := by
  decide +kernel

theorem certs114_1723 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1723 = true := by
  decide +kernel

end Collatz
