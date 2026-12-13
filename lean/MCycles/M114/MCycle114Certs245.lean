import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 976..979
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_976 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_976 = true := by
  decide +kernel

theorem certs114_977 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_977 = true := by
  decide +kernel

theorem certs114_978 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_978 = true := by
  decide +kernel

theorem certs114_979 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_979 = true := by
  decide +kernel

end Collatz
