import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1580..1583
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1580 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1580 = true := by
  decide +kernel

theorem certs113_1581 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1581 = true := by
  decide +kernel

theorem certs113_1582 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1582 = true := by
  decide +kernel

theorem certs113_1583 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1583 = true := by
  decide +kernel

end Collatz
