import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1680..1683
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1680 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1680 = true := by
  decide +kernel

theorem certs113_1681 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1681 = true := by
  decide +kernel

theorem certs113_1682 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1682 = true := by
  decide +kernel

theorem certs113_1683 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1683 = true := by
  decide +kernel

end Collatz
