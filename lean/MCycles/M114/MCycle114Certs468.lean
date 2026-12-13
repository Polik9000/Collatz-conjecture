import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1868..1871
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1868 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1868 = true := by
  decide +kernel

theorem certs114_1869 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1869 = true := by
  decide +kernel

theorem certs114_1870 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1870 = true := by
  decide +kernel

theorem certs114_1871 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1871 = true := by
  decide +kernel

end Collatz
