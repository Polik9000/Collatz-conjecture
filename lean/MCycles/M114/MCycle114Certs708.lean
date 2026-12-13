import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2828..2831
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2828 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2828 = true := by
  decide +kernel

theorem certs114_2829 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2829 = true := by
  decide +kernel

theorem certs114_2830 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2830 = true := by
  decide +kernel

theorem certs114_2831 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2831 = true := by
  decide +kernel

end Collatz
