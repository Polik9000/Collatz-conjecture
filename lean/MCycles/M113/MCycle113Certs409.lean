import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1632..1635
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1632 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1632 = true := by
  decide +kernel

theorem certs113_1633 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1633 = true := by
  decide +kernel

theorem certs113_1634 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1634 = true := by
  decide +kernel

theorem certs113_1635 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1635 = true := by
  decide +kernel

end Collatz
