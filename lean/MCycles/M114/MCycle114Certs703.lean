import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2808..2811
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2808 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2808 = true := by
  decide +kernel

theorem certs114_2809 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2809 = true := by
  decide +kernel

theorem certs114_2810 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2810 = true := by
  decide +kernel

theorem certs114_2811 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2811 = true := by
  decide +kernel

end Collatz
