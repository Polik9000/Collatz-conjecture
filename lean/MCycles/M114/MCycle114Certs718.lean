import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2868..2871
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2868 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2868 = true := by
  decide +kernel

theorem certs114_2869 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2869 = true := by
  decide +kernel

theorem certs114_2870 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2870 = true := by
  decide +kernel

theorem certs114_2871 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2871 = true := by
  decide +kernel

end Collatz
