import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 468..471
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_468 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_468 = true := by
  decide +kernel

theorem certs113_469 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_469 = true := by
  decide +kernel

theorem certs113_470 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_470 = true := by
  decide +kernel

theorem certs113_471 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_471 = true := by
  decide +kernel

end Collatz
