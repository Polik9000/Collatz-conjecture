import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1832..1835
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1832 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1832 = true := by
  decide +kernel

theorem certs114_1833 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1833 = true := by
  decide +kernel

theorem certs114_1834 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1834 = true := by
  decide +kernel

theorem certs114_1835 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1835 = true := by
  decide +kernel

end Collatz
