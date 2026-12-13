import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2840..2843
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2840 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2840 = true := by
  decide +kernel

theorem certs114_2841 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2841 = true := by
  decide +kernel

theorem certs114_2842 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2842 = true := by
  decide +kernel

theorem certs114_2843 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2843 = true := by
  decide +kernel

end Collatz
