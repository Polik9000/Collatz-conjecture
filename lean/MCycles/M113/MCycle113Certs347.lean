import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1384..1387
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1384 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1384 = true := by
  decide +kernel

theorem certs113_1385 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1385 = true := by
  decide +kernel

theorem certs113_1386 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1386 = true := by
  decide +kernel

theorem certs113_1387 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1387 = true := by
  decide +kernel

end Collatz
