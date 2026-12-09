import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1056..1059
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1056 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1056 = true := by
  decide +kernel

theorem certs113_1057 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1057 = true := by
  decide +kernel

theorem certs113_1058 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1058 = true := by
  decide +kernel

theorem certs113_1059 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1059 = true := by
  decide +kernel

end Collatz
