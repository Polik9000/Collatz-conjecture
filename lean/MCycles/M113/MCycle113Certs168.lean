import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 668..671
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_668 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_668 = true := by
  decide +kernel

theorem certs113_669 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_669 = true := by
  decide +kernel

theorem certs113_670 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_670 = true := by
  decide +kernel

theorem certs113_671 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_671 = true := by
  decide +kernel

end Collatz
