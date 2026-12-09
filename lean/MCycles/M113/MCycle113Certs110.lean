import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 436..439
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_436 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_436 = true := by
  decide +kernel

theorem certs113_437 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_437 = true := by
  decide +kernel

theorem certs113_438 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_438 = true := by
  decide +kernel

theorem certs113_439 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_439 = true := by
  decide +kernel

end Collatz
