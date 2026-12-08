import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1016..1019
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_1016 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1016 = true := by
  decide +kernel

theorem certs113_1017 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1017 = true := by
  decide +kernel

theorem certs113_1018 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1018 = true := by
  decide +kernel

theorem certs113_1019 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1019 = true := by
  decide +kernel

end Collatz
