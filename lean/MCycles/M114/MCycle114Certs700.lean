import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2796..2799
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2796 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2796 = true := by
  decide +kernel

theorem certs114_2797 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2797 = true := by
  decide +kernel

theorem certs114_2798 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2798 = true := by
  decide +kernel

theorem certs114_2799 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2799 = true := by
  decide +kernel

end Collatz
