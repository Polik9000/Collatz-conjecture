import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1828..1831
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1828 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1828 = true := by
  decide +kernel

theorem certs113_1829 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1829 = true := by
  decide +kernel

theorem certs113_1830 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1830 = true := by
  decide +kernel

theorem certs113_1831 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1831 = true := by
  decide +kernel

end Collatz
