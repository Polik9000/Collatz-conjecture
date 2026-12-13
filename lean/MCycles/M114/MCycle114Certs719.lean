import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2872..2875
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2872 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2872 = true := by
  decide +kernel

theorem certs114_2873 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2873 = true := by
  decide +kernel

theorem certs114_2874 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2874 = true := by
  decide +kernel

theorem certs114_2875 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2875 = true := by
  decide +kernel

end Collatz
