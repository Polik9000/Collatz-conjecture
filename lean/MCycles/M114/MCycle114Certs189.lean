import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 752..755
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_752 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_752 = true := by
  decide +kernel

theorem certs114_753 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_753 = true := by
  decide +kernel

theorem certs114_754 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_754 = true := by
  decide +kernel

theorem certs114_755 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_755 = true := by
  decide +kernel

end Collatz
