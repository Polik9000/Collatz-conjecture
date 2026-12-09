import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1568..1571
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1568 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1568 = true := by
  decide +kernel

theorem certs113_1569 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1569 = true := by
  decide +kernel

theorem certs113_1570 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1570 = true := by
  decide +kernel

theorem certs113_1571 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1571 = true := by
  decide +kernel

end Collatz
