import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2000..2003
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2000 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2000 = true := by
  decide +kernel

theorem certs114_2001 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2001 = true := by
  decide +kernel

theorem certs114_2002 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2002 = true := by
  decide +kernel

theorem certs114_2003 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2003 = true := by
  decide +kernel

end Collatz
