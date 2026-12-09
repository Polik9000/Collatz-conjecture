import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 584..587
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_584 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_584 = true := by
  decide +kernel

theorem certs113_585 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_585 = true := by
  decide +kernel

theorem certs113_586 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_586 = true := by
  decide +kernel

theorem certs113_587 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_587 = true := by
  decide +kernel

end Collatz
