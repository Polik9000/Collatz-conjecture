import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 340..343
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_340 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_340 = true := by
  decide +kernel

theorem certs113_341 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_341 = true := by
  decide +kernel

theorem certs113_342 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_342 = true := by
  decide +kernel

theorem certs113_343 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_343 = true := by
  decide +kernel

end Collatz
