import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1980..1983
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1980 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1980 = true := by
  decide +kernel

theorem certs114_1981 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1981 = true := by
  decide +kernel

theorem certs114_1982 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1982 = true := by
  decide +kernel

theorem certs114_1983 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1983 = true := by
  decide +kernel

end Collatz
