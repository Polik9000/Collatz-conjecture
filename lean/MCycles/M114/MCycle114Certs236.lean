import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 940..943
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_940 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_940 = true := by
  decide +kernel

theorem certs114_941 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_941 = true := by
  decide +kernel

theorem certs114_942 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_942 = true := by
  decide +kernel

theorem certs114_943 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_943 = true := by
  decide +kernel

end Collatz
