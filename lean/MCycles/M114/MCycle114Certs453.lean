import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1808..1811
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1808 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1808 = true := by
  decide +kernel

theorem certs114_1809 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1809 = true := by
  decide +kernel

theorem certs114_1810 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1810 = true := by
  decide +kernel

theorem certs114_1811 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1811 = true := by
  decide +kernel

end Collatz
