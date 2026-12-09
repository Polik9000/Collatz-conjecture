import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 548..551
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_548 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_548 = true := by
  decide +kernel

theorem certs113_549 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_549 = true := by
  decide +kernel

theorem certs113_550 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_550 = true := by
  decide +kernel

theorem certs113_551 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_551 = true := by
  decide +kernel

end Collatz
