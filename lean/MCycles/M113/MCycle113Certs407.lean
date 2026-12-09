import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1624..1627
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1624 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1624 = true := by
  decide +kernel

theorem certs113_1625 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1625 = true := by
  decide +kernel

theorem certs113_1626 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1626 = true := by
  decide +kernel

theorem certs113_1627 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1627 = true := by
  decide +kernel

end Collatz
