import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 16..19
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_16 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_16 = true := by
  decide +kernel

theorem certs114_17 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_17 = true := by
  decide +kernel

theorem certs114_18 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_18 = true := by
  decide +kernel

theorem certs114_19 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_19 = true := by
  decide +kernel

end Collatz
