import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1820..1823
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1820 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1820 = true := by
  decide +kernel

theorem certs114_1821 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1821 = true := by
  decide +kernel

theorem certs114_1822 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1822 = true := by
  decide +kernel

theorem certs114_1823 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1823 = true := by
  decide +kernel

end Collatz
