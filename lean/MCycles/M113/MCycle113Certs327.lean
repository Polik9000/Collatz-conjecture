import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1304..1307
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1304 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1304 = true := by
  decide +kernel

theorem certs113_1305 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1305 = true := by
  decide +kernel

theorem certs113_1306 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1306 = true := by
  decide +kernel

theorem certs113_1307 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1307 = true := by
  decide +kernel

end Collatz
