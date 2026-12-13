import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2732..2735
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2732 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2732 = true := by
  decide +kernel

theorem certs114_2733 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2733 = true := by
  decide +kernel

theorem certs114_2734 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2734 = true := by
  decide +kernel

theorem certs114_2735 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2735 = true := by
  decide +kernel

end Collatz
