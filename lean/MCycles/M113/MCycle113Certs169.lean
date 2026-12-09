import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 672..675
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_672 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_672 = true := by
  decide +kernel

theorem certs113_673 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_673 = true := by
  decide +kernel

theorem certs113_674 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_674 = true := by
  decide +kernel

theorem certs113_675 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_675 = true := by
  decide +kernel

end Collatz
