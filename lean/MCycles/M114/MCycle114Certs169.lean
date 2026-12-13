import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 672..675
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_672 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_672 = true := by
  decide +kernel

theorem certs114_673 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_673 = true := by
  decide +kernel

theorem certs114_674 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_674 = true := by
  decide +kernel

theorem certs114_675 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_675 = true := by
  decide +kernel

end Collatz
