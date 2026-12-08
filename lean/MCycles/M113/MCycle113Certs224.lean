import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 892..895
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_892 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_892 = true := by
  decide +kernel

theorem certs113_893 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_893 = true := by
  decide +kernel

theorem certs113_894 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_894 = true := by
  decide +kernel

theorem certs113_895 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_895 = true := by
  decide +kernel

end Collatz
