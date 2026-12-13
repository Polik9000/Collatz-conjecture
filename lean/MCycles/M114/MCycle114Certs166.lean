import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 660..663
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_660 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_660 = true := by
  decide +kernel

theorem certs114_661 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_661 = true := by
  decide +kernel

theorem certs114_662 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_662 = true := by
  decide +kernel

theorem certs114_663 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_663 = true := by
  decide +kernel

end Collatz
