import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1608..1611
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1608 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1608 = true := by
  decide +kernel

theorem certs113_1609 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1609 = true := by
  decide +kernel

theorem certs113_1610 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1610 = true := by
  decide +kernel

theorem certs113_1611 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1611 = true := by
  decide +kernel

end Collatz
