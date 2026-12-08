import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1660..1663
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1660 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1660 = true := by
  decide +kernel

theorem certs113_1661 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1661 = true := by
  decide +kernel

theorem certs113_1662 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1662 = true := by
  decide +kernel

theorem certs113_1663 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1663 = true := by
  decide +kernel

end Collatz
