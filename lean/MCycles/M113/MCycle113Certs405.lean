import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1616..1619
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1616 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1616 = true := by
  decide +kernel

theorem certs113_1617 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1617 = true := by
  decide +kernel

theorem certs113_1618 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1618 = true := by
  decide +kernel

theorem certs113_1619 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1619 = true := by
  decide +kernel

end Collatz
