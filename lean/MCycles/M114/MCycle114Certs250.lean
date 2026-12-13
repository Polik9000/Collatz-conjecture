import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 996..999
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_996 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_996 = true := by
  decide +kernel

theorem certs114_997 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_997 = true := by
  decide +kernel

theorem certs114_998 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_998 = true := by
  decide +kernel

theorem certs114_999 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_999 = true := by
  decide +kernel

end Collatz
