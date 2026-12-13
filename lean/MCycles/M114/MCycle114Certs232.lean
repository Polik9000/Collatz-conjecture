import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 924..927
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_924 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_924 = true := by
  decide +kernel

theorem certs114_925 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_925 = true := by
  decide +kernel

theorem certs114_926 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_926 = true := by
  decide +kernel

theorem certs114_927 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_927 = true := by
  decide +kernel

end Collatz
