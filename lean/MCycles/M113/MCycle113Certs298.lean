import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1188..1191
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1188 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1188 = true := by
  decide +kernel

theorem certs113_1189 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1189 = true := by
  decide +kernel

theorem certs113_1190 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1190 = true := by
  decide +kernel

theorem certs113_1191 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1191 = true := by
  decide +kernel

end Collatz
