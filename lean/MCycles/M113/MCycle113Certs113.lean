import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 448..451
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_448 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_448 = true := by
  decide +kernel

theorem certs113_449 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_449 = true := by
  decide +kernel

theorem certs113_450 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_450 = true := by
  decide +kernel

theorem certs113_451 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_451 = true := by
  decide +kernel

end Collatz
