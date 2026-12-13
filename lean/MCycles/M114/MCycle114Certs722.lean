import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2884..2887
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2884 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2884 = true := by
  decide +kernel

theorem certs114_2885 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2885 = true := by
  decide +kernel

theorem certs114_2886 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2886 = true := by
  decide +kernel

theorem certs114_2887 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2887 = true := by
  decide +kernel

end Collatz
