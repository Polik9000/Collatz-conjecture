import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2904..2907
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2904 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2904 = true := by
  decide +kernel

theorem certs114_2905 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2905 = true := by
  decide +kernel

theorem certs114_2906 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2906 = true := by
  decide +kernel

theorem certs114_2907 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2907 = true := by
  decide +kernel

end Collatz
