import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1080..1083
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1080 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1080 = true := by
  decide +kernel

theorem certs113_1081 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1081 = true := by
  decide +kernel

theorem certs113_1082 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1082 = true := by
  decide +kernel

theorem certs113_1083 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1083 = true := by
  decide +kernel

end Collatz
