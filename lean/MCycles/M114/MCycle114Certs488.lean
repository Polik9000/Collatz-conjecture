import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1948..1951
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1948 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1948 = true := by
  decide +kernel

theorem certs114_1949 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1949 = true := by
  decide +kernel

theorem certs114_1950 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1950 = true := by
  decide +kernel

theorem certs114_1951 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1951 = true := by
  decide +kernel

end Collatz
