import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1852..1855
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1852 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1852 = true := by
  decide +kernel

theorem certs113_1853 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1853 = true := by
  decide +kernel

theorem certs113_1854 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1854 = true := by
  decide +kernel

theorem certs113_1855 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1855 = true := by
  decide +kernel

end Collatz
