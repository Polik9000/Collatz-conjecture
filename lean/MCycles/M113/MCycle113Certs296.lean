import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1180..1183
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1180 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1180 = true := by
  decide +kernel

theorem certs113_1181 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1181 = true := by
  decide +kernel

theorem certs113_1182 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1182 = true := by
  decide +kernel

theorem certs113_1183 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1183 = true := by
  decide +kernel

end Collatz
