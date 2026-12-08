import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1308..1311
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1308 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1308 = true := by
  decide +kernel

theorem certs113_1309 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1309 = true := by
  decide +kernel

theorem certs113_1310 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1310 = true := by
  decide +kernel

theorem certs113_1311 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1311 = true := by
  decide +kernel

end Collatz
