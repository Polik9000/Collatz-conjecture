import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1800..1803
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1800 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1800 = true := by
  decide +kernel

theorem certs114_1801 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1801 = true := by
  decide +kernel

theorem certs114_1802 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1802 = true := by
  decide +kernel

theorem certs114_1803 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1803 = true := by
  decide +kernel

end Collatz
