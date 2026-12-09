import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1552..1555
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1552 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1552 = true := by
  decide +kernel

theorem certs113_1553 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1553 = true := by
  decide +kernel

theorem certs113_1554 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1554 = true := by
  decide +kernel

theorem certs113_1555 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1555 = true := by
  decide +kernel

end Collatz
