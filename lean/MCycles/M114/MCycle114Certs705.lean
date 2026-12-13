import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2816..2819
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2816 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2816 = true := by
  decide +kernel

theorem certs114_2817 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2817 = true := by
  decide +kernel

theorem certs114_2818 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2818 = true := by
  decide +kernel

theorem certs114_2819 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2819 = true := by
  decide +kernel

end Collatz
