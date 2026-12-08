import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 328..331
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_328 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_328 = true := by
  decide +kernel

theorem certs113_329 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_329 = true := by
  decide +kernel

theorem certs113_330 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_330 = true := by
  decide +kernel

theorem certs113_331 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_331 = true := by
  decide +kernel

end Collatz
