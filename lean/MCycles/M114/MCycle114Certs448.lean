import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1788..1791
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1788 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1788 = true := by
  decide +kernel

theorem certs114_1789 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1789 = true := by
  decide +kernel

theorem certs114_1790 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1790 = true := by
  decide +kernel

theorem certs114_1791 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1791 = true := by
  decide +kernel

end Collatz
