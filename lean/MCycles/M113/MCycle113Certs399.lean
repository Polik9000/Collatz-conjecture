import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1592..1595
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1592 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1592 = true := by
  decide +kernel

theorem certs113_1593 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1593 = true := by
  decide +kernel

theorem certs113_1594 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1594 = true := by
  decide +kernel

theorem certs113_1595 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1595 = true := by
  decide +kernel

end Collatz
