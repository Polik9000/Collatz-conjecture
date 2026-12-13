import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1724..1727
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1724 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1724 = true := by
  decide +kernel

theorem certs114_1725 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1725 = true := by
  decide +kernel

theorem certs114_1726 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1726 = true := by
  decide +kernel

theorem certs114_1727 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1727 = true := by
  decide +kernel

end Collatz
