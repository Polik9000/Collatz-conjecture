import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1796..1799
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1796 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1796 = true := by
  decide +kernel

theorem certs114_1797 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1797 = true := by
  decide +kernel

theorem certs114_1798 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1798 = true := by
  decide +kernel

theorem certs114_1799 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1799 = true := by
  decide +kernel

end Collatz
