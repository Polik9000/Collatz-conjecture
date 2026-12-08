import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1536..1539
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1536 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1536 = true := by
  decide +kernel

theorem certs113_1537 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1537 = true := by
  decide +kernel

theorem certs113_1538 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1538 = true := by
  decide +kernel

theorem certs113_1539 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1539 = true := by
  decide +kernel

end Collatz
