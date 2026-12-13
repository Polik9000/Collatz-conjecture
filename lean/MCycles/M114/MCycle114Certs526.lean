import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2100..2103
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2100 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2100 = true := by
  decide +kernel

theorem certs114_2101 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2101 = true := by
  decide +kernel

theorem certs114_2102 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2102 = true := by
  decide +kernel

theorem certs114_2103 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2103 = true := by
  decide +kernel

end Collatz
