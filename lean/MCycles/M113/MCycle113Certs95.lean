import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 376..379
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_376 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_376 = true := by
  decide +kernel

theorem certs113_377 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_377 = true := by
  decide +kernel

theorem certs113_378 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_378 = true := by
  decide +kernel

theorem certs113_379 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_379 = true := by
  decide +kernel

end Collatz
