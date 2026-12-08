import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1840..1843
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1840 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1840 = true := by
  decide +kernel

theorem certs113_1841 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1841 = true := by
  decide +kernel

theorem certs113_1842 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1842 = true := by
  decide +kernel

theorem certs113_1843 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1843 = true := by
  decide +kernel

end Collatz
