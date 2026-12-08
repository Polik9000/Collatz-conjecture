import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1704..1707
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1704 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1704 = true := by
  decide +kernel

theorem certs113_1705 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1705 = true := by
  decide +kernel

theorem certs113_1706 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1706 = true := by
  decide +kernel

theorem certs113_1707 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1707 = true := by
  decide +kernel

end Collatz
