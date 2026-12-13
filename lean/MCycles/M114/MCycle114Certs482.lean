import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1924..1927
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1924 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1924 = true := by
  decide +kernel

theorem certs114_1925 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1925 = true := by
  decide +kernel

theorem certs114_1926 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1926 = true := by
  decide +kernel

theorem certs114_1927 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1927 = true := by
  decide +kernel

end Collatz
