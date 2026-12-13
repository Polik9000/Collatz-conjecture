import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2748..2751
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2748 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2748 = true := by
  decide +kernel

theorem certs114_2749 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2749 = true := by
  decide +kernel

theorem certs114_2750 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2750 = true := by
  decide +kernel

theorem certs114_2751 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2751 = true := by
  decide +kernel

end Collatz
