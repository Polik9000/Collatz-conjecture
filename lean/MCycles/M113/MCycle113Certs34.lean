import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 132..135
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_132 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_132 = true := by
  decide +kernel

theorem certs113_133 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_133 = true := by
  decide +kernel

theorem certs113_134 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_134 = true := by
  decide +kernel

theorem certs113_135 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_135 = true := by
  decide +kernel

end Collatz
