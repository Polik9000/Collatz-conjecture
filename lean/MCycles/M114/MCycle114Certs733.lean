import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2928..2931
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2928 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2928 = true := by
  decide +kernel

theorem certs114_2929 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2929 = true := by
  decide +kernel

theorem certs114_2930 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2930 = true := by
  decide +kernel

theorem certs114_2931 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2931 = true := by
  decide +kernel

end Collatz
