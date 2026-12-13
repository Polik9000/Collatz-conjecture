import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1784..1787
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1784 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1784 = true := by
  decide +kernel

theorem certs114_1785 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1785 = true := by
  decide +kernel

theorem certs114_1786 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1786 = true := by
  decide +kernel

theorem certs114_1787 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1787 = true := by
  decide +kernel

end Collatz
