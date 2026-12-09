import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1340..1343
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1340 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1340 = true := by
  decide +kernel

theorem certs113_1341 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1341 = true := by
  decide +kernel

theorem certs113_1342 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1342 = true := by
  decide +kernel

theorem certs113_1343 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1343 = true := by
  decide +kernel

end Collatz
