import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 572..575
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_572 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_572 = true := by
  decide +kernel

theorem certs113_573 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_573 = true := by
  decide +kernel

theorem certs113_574 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_574 = true := by
  decide +kernel

theorem certs113_575 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_575 = true := by
  decide +kernel

end Collatz
