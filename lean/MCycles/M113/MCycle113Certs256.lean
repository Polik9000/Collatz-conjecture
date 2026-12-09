import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 1020..1023
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_1020 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1020 = true := by
  decide +kernel

theorem certs113_1021 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1021 = true := by
  decide +kernel

theorem certs113_1022 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1022 = true := by
  decide +kernel

theorem certs113_1023 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_1023 = true := by
  decide +kernel

end Collatz
