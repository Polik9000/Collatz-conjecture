import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 676..679
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_676 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_676 = true := by
  decide +kernel

theorem certs114_677 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_677 = true := by
  decide +kernel

theorem certs114_678 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_678 = true := by
  decide +kernel

theorem certs114_679 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_679 = true := by
  decide +kernel

end Collatz
