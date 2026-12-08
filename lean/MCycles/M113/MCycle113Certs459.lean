import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1832..1835
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1832 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1832 = true := by
  decide +kernel

theorem certs113_1833 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1833 = true := by
  decide +kernel

theorem certs113_1834 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1834 = true := by
  decide +kernel

theorem certs113_1835 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1835 = true := by
  decide +kernel

end Collatz
