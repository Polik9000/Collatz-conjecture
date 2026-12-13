import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2048..2051
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2048 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2048 = true := by
  decide +kernel

theorem certs114_2049 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2049 = true := by
  decide +kernel

theorem certs114_2050 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2050 = true := by
  decide +kernel

theorem certs114_2051 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2051 = true := by
  decide +kernel

end Collatz
