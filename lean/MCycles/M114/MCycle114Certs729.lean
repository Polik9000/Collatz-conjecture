import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2912..2915
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2912 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2912 = true := by
  decide +kernel

theorem certs114_2913 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2913 = true := by
  decide +kernel

theorem certs114_2914 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2914 = true := by
  decide +kernel

theorem certs114_2915 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2915 = true := by
  decide +kernel

end Collatz
