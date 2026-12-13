import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2896..2899
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2896 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2896 = true := by
  decide +kernel

theorem certs114_2897 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2897 = true := by
  decide +kernel

theorem certs114_2898 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2898 = true := by
  decide +kernel

theorem certs114_2899 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2899 = true := by
  decide +kernel

end Collatz
