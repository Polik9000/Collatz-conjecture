import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1908..1911
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1908 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1908 = true := by
  decide +kernel

theorem certs114_1909 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1909 = true := by
  decide +kernel

theorem certs114_1910 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1910 = true := by
  decide +kernel

theorem certs114_1911 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1911 = true := by
  decide +kernel

end Collatz
