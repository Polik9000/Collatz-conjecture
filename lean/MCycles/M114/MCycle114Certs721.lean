import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2880..2883
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2880 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2880 = true := by
  decide +kernel

theorem certs114_2881 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2881 = true := by
  decide +kernel

theorem certs114_2882 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2882 = true := by
  decide +kernel

theorem certs114_2883 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2883 = true := by
  decide +kernel

end Collatz
