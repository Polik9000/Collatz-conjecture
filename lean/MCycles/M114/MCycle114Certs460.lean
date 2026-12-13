import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1836..1839
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1836 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1836 = true := by
  decide +kernel

theorem certs114_1837 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1837 = true := by
  decide +kernel

theorem certs114_1838 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1838 = true := by
  decide +kernel

theorem certs114_1839 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1839 = true := by
  decide +kernel

end Collatz
