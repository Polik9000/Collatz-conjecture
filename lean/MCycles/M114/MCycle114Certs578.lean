import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2308..2311
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2308 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2308 = true := by
  decide +kernel

theorem certs114_2309 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2309 = true := by
  decide +kernel

theorem certs114_2310 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2310 = true := by
  decide +kernel

theorem certs114_2311 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2311 = true := by
  decide +kernel

end Collatz
