import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 772..775
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_772 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_772 = true := by
  decide +kernel

theorem certs114_773 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_773 = true := by
  decide +kernel

theorem certs114_774 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_774 = true := by
  decide +kernel

theorem certs114_775 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_775 = true := by
  decide +kernel

end Collatz
