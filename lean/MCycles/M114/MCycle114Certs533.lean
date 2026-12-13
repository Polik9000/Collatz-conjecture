import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2128..2131
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2128 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2128 = true := by
  decide +kernel

theorem certs114_2129 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2129 = true := by
  decide +kernel

theorem certs114_2130 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2130 = true := by
  decide +kernel

theorem certs114_2131 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2131 = true := by
  decide +kernel

end Collatz
