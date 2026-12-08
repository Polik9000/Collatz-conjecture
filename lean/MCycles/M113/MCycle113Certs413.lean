import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1648..1651
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1648 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1648 = true := by
  decide +kernel

theorem certs113_1649 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1649 = true := by
  decide +kernel

theorem certs113_1650 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1650 = true := by
  decide +kernel

theorem certs113_1651 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1651 = true := by
  decide +kernel

end Collatz
