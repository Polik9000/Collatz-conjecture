import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 392..395
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_392 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_392 = true := by
  decide +kernel

theorem certs113_393 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_393 = true := by
  decide +kernel

theorem certs113_394 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_394 = true := by
  decide +kernel

theorem certs113_395 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_395 = true := by
  decide +kernel

end Collatz
