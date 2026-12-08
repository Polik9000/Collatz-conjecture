import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1144..1147
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1144 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1144 = true := by
  decide +kernel

theorem certs113_1145 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1145 = true := by
  decide +kernel

theorem certs113_1146 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1146 = true := by
  decide +kernel

theorem certs113_1147 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1147 = true := by
  decide +kernel

end Collatz
