import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1744..1747
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1744 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1744 = true := by
  decide +kernel

theorem certs113_1745 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1745 = true := by
  decide +kernel

theorem certs113_1746 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1746 = true := by
  decide +kernel

theorem certs113_1747 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1747 = true := by
  decide +kernel

end Collatz
