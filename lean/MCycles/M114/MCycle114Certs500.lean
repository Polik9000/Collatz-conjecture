import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1996..1999
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1996 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1996 = true := by
  decide +kernel

theorem certs114_1997 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1997 = true := by
  decide +kernel

theorem certs114_1998 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1998 = true := by
  decide +kernel

theorem certs114_1999 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1999 = true := by
  decide +kernel

end Collatz
