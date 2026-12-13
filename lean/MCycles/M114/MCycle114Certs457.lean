import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1824..1827
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1824 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1824 = true := by
  decide +kernel

theorem certs114_1825 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1825 = true := by
  decide +kernel

theorem certs114_1826 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1826 = true := by
  decide +kernel

theorem certs114_1827 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1827 = true := by
  decide +kernel

end Collatz
