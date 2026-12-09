import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 620..623
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_620 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_620 = true := by
  decide +kernel

theorem certs113_621 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_621 = true := by
  decide +kernel

theorem certs113_622 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_622 = true := by
  decide +kernel

theorem certs113_623 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_623 = true := by
  decide +kernel

end Collatz
