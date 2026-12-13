import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2728..2731
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2728 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2728 = true := by
  decide +kernel

theorem certs114_2729 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2729 = true := by
  decide +kernel

theorem certs114_2730 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2730 = true := by
  decide +kernel

theorem certs114_2731 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2731 = true := by
  decide +kernel

end Collatz
