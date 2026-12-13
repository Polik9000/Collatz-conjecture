import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 632..635
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_632 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_632 = true := by
  decide +kernel

theorem certs114_633 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_633 = true := by
  decide +kernel

theorem certs114_634 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_634 = true := by
  decide +kernel

theorem certs114_635 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_635 = true := by
  decide +kernel

end Collatz
