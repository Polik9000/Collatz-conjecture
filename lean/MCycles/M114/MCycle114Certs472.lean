import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1884..1887
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1884 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1884 = true := by
  decide +kernel

theorem certs114_1885 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1885 = true := by
  decide +kernel

theorem certs114_1886 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1886 = true := by
  decide +kernel

theorem certs114_1887 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1887 = true := by
  decide +kernel

end Collatz
