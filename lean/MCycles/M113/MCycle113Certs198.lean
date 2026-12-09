import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 788..791
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_788 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_788 = true := by
  decide +kernel

theorem certs113_789 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_789 = true := by
  decide +kernel

theorem certs113_790 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_790 = true := by
  decide +kernel

theorem certs113_791 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_791 = true := by
  decide +kernel

end Collatz
