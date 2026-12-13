import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2936..2939
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2936 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2936 = true := by
  decide +kernel

theorem certs114_2937 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2937 = true := by
  decide +kernel

theorem certs114_2938 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2938 = true := by
  decide +kernel

theorem certs114_2939 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2939 = true := by
  decide +kernel

end Collatz
