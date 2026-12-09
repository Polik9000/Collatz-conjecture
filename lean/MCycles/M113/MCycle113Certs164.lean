import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 652..655
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_652 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_652 = true := by
  decide +kernel

theorem certs113_653 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_653 = true := by
  decide +kernel

theorem certs113_654 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_654 = true := by
  decide +kernel

theorem certs113_655 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_655 = true := by
  decide +kernel

end Collatz
