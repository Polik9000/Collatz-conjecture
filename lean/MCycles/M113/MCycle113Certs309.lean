import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1232..1235
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1232 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1232 = true := by
  decide +kernel

theorem certs113_1233 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1233 = true := by
  decide +kernel

theorem certs113_1234 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1234 = true := by
  decide +kernel

theorem certs113_1235 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1235 = true := by
  decide +kernel

end Collatz
