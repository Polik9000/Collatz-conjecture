import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1416..1419
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1416 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1416 = true := by
  decide +kernel

theorem certs113_1417 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1417 = true := by
  decide +kernel

theorem certs113_1418 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1418 = true := by
  decide +kernel

theorem certs113_1419 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1419 = true := by
  decide +kernel

end Collatz
