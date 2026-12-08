import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 224..227
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_224 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_224 = true := by
  decide +kernel

theorem certs113_225 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_225 = true := by
  decide +kernel

theorem certs113_226 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_226 = true := by
  decide +kernel

theorem certs113_227 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_227 = true := by
  decide +kernel

end Collatz
