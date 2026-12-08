import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 152..155
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_152 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_152 = true := by
  decide +kernel

theorem certs113_153 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_153 = true := by
  decide +kernel

theorem certs113_154 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_154 = true := by
  decide +kernel

theorem certs113_155 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_155 = true := by
  decide +kernel

end Collatz
