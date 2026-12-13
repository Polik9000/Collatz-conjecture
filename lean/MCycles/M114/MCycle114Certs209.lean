import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 832..835
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_832 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_832 = true := by
  decide +kernel

theorem certs114_833 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_833 = true := by
  decide +kernel

theorem certs114_834 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_834 = true := by
  decide +kernel

theorem certs114_835 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_835 = true := by
  decide +kernel

end Collatz
