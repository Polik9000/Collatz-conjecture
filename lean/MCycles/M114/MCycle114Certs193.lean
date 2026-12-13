import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 768..771
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_768 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_768 = true := by
  decide +kernel

theorem certs114_769 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_769 = true := by
  decide +kernel

theorem certs114_770 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_770 = true := by
  decide +kernel

theorem certs114_771 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_771 = true := by
  decide +kernel

end Collatz
