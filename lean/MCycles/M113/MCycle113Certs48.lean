import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 188..191
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_188 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_188 = true := by
  decide +kernel

theorem certs113_189 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_189 = true := by
  decide +kernel

theorem certs113_190 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_190 = true := by
  decide +kernel

theorem certs113_191 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_191 = true := by
  decide +kernel

end Collatz
