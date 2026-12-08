import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 368..371
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_368 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_368 = true := by
  decide +kernel

theorem certs113_369 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_369 = true := by
  decide +kernel

theorem certs113_370 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_370 = true := by
  decide +kernel

theorem certs113_371 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_371 = true := by
  decide +kernel

end Collatz
