import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1956..1959
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1956 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1956 = true := by
  decide +kernel

theorem certs114_1957 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1957 = true := by
  decide +kernel

theorem certs114_1958 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1958 = true := by
  decide +kernel

theorem certs114_1959 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1959 = true := by
  decide +kernel

end Collatz
