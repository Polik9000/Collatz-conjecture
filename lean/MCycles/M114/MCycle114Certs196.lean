import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 780..783
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_780 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_780 = true := by
  decide +kernel

theorem certs114_781 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_781 = true := by
  decide +kernel

theorem certs114_782 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_782 = true := by
  decide +kernel

theorem certs114_783 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_783 = true := by
  decide +kernel

end Collatz
