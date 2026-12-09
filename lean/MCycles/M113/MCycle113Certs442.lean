import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1764..1767
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1764 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1764 = true := by
  decide +kernel

theorem certs113_1765 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1765 = true := by
  decide +kernel

theorem certs113_1766 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1766 = true := by
  decide +kernel

theorem certs113_1767 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1767 = true := by
  decide +kernel

end Collatz
