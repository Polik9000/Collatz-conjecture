import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 484..487
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_484 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_484 = true := by
  decide +kernel

theorem certs113_485 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_485 = true := by
  decide +kernel

theorem certs113_486 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_486 = true := by
  decide +kernel

theorem certs113_487 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_487 = true := by
  decide +kernel

end Collatz
