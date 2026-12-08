import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 252..255
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_252 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_252 = true := by
  decide +kernel

theorem certs113_253 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_253 = true := by
  decide +kernel

theorem certs113_254 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_254 = true := by
  decide +kernel

theorem certs113_255 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_255 = true := by
  decide +kernel

end Collatz
