import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1528..1531
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1528 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1528 = true := by
  decide +kernel

theorem certs113_1529 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1529 = true := by
  decide +kernel

theorem certs113_1530 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1530 = true := by
  decide +kernel

theorem certs113_1531 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1531 = true := by
  decide +kernel

end Collatz
