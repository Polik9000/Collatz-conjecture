import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 948..951
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_948 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_948 = true := by
  decide +kernel

theorem certs113_949 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_949 = true := by
  decide +kernel

theorem certs113_950 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_950 = true := by
  decide +kernel

theorem certs113_951 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_951 = true := by
  decide +kernel

end Collatz
