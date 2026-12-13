import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2820..2823
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2820 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2820 = true := by
  decide +kernel

theorem certs114_2821 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2821 = true := by
  decide +kernel

theorem certs114_2822 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2822 = true := by
  decide +kernel

theorem certs114_2823 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2823 = true := by
  decide +kernel

end Collatz
