import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1812..1815
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1812 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1812 = true := by
  decide +kernel

theorem certs114_1813 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1813 = true := by
  decide +kernel

theorem certs114_1814 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1814 = true := by
  decide +kernel

theorem certs114_1815 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1815 = true := by
  decide +kernel

end Collatz
