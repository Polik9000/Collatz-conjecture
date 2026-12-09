import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 372..375
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_372 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_372 = true := by
  decide +kernel

theorem certs113_373 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_373 = true := by
  decide +kernel

theorem certs113_374 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_374 = true := by
  decide +kernel

theorem certs113_375 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_375 = true := by
  decide +kernel

end Collatz
