import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 496..499
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_496 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_496 = true := by
  decide +kernel

theorem certs113_497 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_497 = true := by
  decide +kernel

theorem certs113_498 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_498 = true := by
  decide +kernel

theorem certs113_499 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_499 = true := by
  decide +kernel

end Collatz
