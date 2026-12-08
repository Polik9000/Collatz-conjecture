import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 184..187
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_184 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_184 = true := by
  decide +kernel

theorem certs113_185 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_185 = true := by
  decide +kernel

theorem certs113_186 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_186 = true := by
  decide +kernel

theorem certs113_187 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_187 = true := by
  decide +kernel

end Collatz
