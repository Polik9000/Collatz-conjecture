import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1852..1855
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1852 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1852 = true := by
  decide +kernel

theorem certs114_1853 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1853 = true := by
  decide +kernel

theorem certs114_1854 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1854 = true := by
  decide +kernel

theorem certs114_1855 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1855 = true := by
  decide +kernel

end Collatz
