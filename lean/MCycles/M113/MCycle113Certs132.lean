import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 524..527
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_524 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_524 = true := by
  decide +kernel

theorem certs113_525 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_525 = true := by
  decide +kernel

theorem certs113_526 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_526 = true := by
  decide +kernel

theorem certs113_527 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_527 = true := by
  decide +kernel

end Collatz
