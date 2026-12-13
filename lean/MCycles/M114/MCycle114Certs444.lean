import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1772..1775
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1772 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1772 = true := by
  decide +kernel

theorem certs114_1773 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1773 = true := by
  decide +kernel

theorem certs114_1774 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1774 = true := by
  decide +kernel

theorem certs114_1775 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1775 = true := by
  decide +kernel

end Collatz
