import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 532..535
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_532 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_532 = true := by
  decide +kernel

theorem certs113_533 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_533 = true := by
  decide +kernel

theorem certs113_534 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_534 = true := by
  decide +kernel

theorem certs113_535 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_535 = true := by
  decide +kernel

end Collatz
