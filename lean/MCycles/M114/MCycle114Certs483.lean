import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1928..1931
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1928 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1928 = true := by
  decide +kernel

theorem certs114_1929 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1929 = true := by
  decide +kernel

theorem certs114_1930 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1930 = true := by
  decide +kernel

theorem certs114_1931 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1931 = true := by
  decide +kernel

end Collatz
