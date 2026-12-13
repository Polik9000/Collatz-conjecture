import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2504..2507
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2504 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2504 = true := by
  decide +kernel

theorem certs114_2505 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2505 = true := by
  decide +kernel

theorem certs114_2506 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2506 = true := by
  decide +kernel

theorem certs114_2507 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2507 = true := by
  decide +kernel

end Collatz
