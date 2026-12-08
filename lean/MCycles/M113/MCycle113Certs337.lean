import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1344..1347
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1344 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1344 = true := by
  decide +kernel

theorem certs113_1345 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1345 = true := by
  decide +kernel

theorem certs113_1346 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1346 = true := by
  decide +kernel

theorem certs113_1347 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1347 = true := by
  decide +kernel

end Collatz
