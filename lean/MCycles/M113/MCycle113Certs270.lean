import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1076..1079
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1076 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1076 = true := by
  decide +kernel

theorem certs113_1077 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1077 = true := by
  decide +kernel

theorem certs113_1078 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1078 = true := by
  decide +kernel

theorem certs113_1079 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1079 = true := by
  decide +kernel

end Collatz
