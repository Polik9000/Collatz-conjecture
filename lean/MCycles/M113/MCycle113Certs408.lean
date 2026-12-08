import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1628..1631
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1628 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1628 = true := by
  decide +kernel

theorem certs113_1629 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1629 = true := by
  decide +kernel

theorem certs113_1630 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1630 = true := by
  decide +kernel

theorem certs113_1631 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1631 = true := by
  decide +kernel

end Collatz
