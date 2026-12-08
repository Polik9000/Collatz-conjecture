import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1652..1655
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1652 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1652 = true := by
  decide +kernel

theorem certs113_1653 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1653 = true := by
  decide +kernel

theorem certs113_1654 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1654 = true := by
  decide +kernel

theorem certs113_1655 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1655 = true := by
  decide +kernel

end Collatz
