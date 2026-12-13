import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1992..1995
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1992 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1992 = true := by
  decide +kernel

theorem certs114_1993 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1993 = true := by
  decide +kernel

theorem certs114_1994 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1994 = true := by
  decide +kernel

theorem certs114_1995 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1995 = true := by
  decide +kernel

end Collatz
