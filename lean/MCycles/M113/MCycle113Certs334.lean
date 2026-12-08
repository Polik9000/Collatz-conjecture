import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1332..1335
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1332 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1332 = true := by
  decide +kernel

theorem certs113_1333 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1333 = true := by
  decide +kernel

theorem certs113_1334 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1334 = true := by
  decide +kernel

theorem certs113_1335 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1335 = true := by
  decide +kernel

end Collatz
