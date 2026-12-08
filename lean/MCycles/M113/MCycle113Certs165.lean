import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 656..659
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_656 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_656 = true := by
  decide +kernel

theorem certs113_657 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_657 = true := by
  decide +kernel

theorem certs113_658 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_658 = true := by
  decide +kernel

theorem certs113_659 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_659 = true := by
  decide +kernel

end Collatz
