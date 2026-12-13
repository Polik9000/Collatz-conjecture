import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2864..2867
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2864 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2864 = true := by
  decide +kernel

theorem certs114_2865 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2865 = true := by
  decide +kernel

theorem certs114_2866 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2866 = true := by
  decide +kernel

theorem certs114_2867 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2867 = true := by
  decide +kernel

end Collatz
