import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 992..995
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_992 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_992 = true := by
  decide +kernel

theorem certs114_993 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_993 = true := by
  decide +kernel

theorem certs114_994 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_994 = true := by
  decide +kernel

theorem certs114_995 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_995 = true := by
  decide +kernel

end Collatz
