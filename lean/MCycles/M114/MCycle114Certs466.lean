import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1860..1863
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1860 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1860 = true := by
  decide +kernel

theorem certs114_1861 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1861 = true := by
  decide +kernel

theorem certs114_1862 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1862 = true := by
  decide +kernel

theorem certs114_1863 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1863 = true := by
  decide +kernel

end Collatz
