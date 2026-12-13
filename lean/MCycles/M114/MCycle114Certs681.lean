import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2720..2723
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2720 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2720 = true := by
  decide +kernel

theorem certs114_2721 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2721 = true := by
  decide +kernel

theorem certs114_2722 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2722 = true := by
  decide +kernel

theorem certs114_2723 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2723 = true := by
  decide +kernel

end Collatz
