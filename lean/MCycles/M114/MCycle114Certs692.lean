import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2764..2767
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2764 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2764 = true := by
  decide +kernel

theorem certs114_2765 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2765 = true := by
  decide +kernel

theorem certs114_2766 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2766 = true := by
  decide +kernel

theorem certs114_2767 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2767 = true := by
  decide +kernel

end Collatz
