import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 608..611
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_608 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_608 = true := by
  decide +kernel

theorem certs113_609 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_609 = true := by
  decide +kernel

theorem certs113_610 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_610 = true := by
  decide +kernel

theorem certs113_611 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_611 = true := by
  decide +kernel

end Collatz
