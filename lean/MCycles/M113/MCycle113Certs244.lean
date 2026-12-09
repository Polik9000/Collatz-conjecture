import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 972..975
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_972 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_972 = true := by
  decide +kernel

theorem certs113_973 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_973 = true := by
  decide +kernel

theorem certs113_974 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_974 = true := by
  decide +kernel

theorem certs113_975 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_975 = true := by
  decide +kernel

end Collatz
