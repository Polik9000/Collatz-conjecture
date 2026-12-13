import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2600..2603
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2600 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2600 = true := by
  decide +kernel

theorem certs114_2601 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2601 = true := by
  decide +kernel

theorem certs114_2602 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2602 = true := by
  decide +kernel

theorem certs114_2603 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2603 = true := by
  decide +kernel

end Collatz
