import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2760..2763
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2760 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2760 = true := by
  decide +kernel

theorem certs114_2761 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2761 = true := by
  decide +kernel

theorem certs114_2762 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2762 = true := by
  decide +kernel

theorem certs114_2763 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2763 = true := by
  decide +kernel

end Collatz
