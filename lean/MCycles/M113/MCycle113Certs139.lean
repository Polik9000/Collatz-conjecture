import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 552..555
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_552 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_552 = true := by
  decide +kernel

theorem certs113_553 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_553 = true := by
  decide +kernel

theorem certs113_554 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_554 = true := by
  decide +kernel

theorem certs113_555 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_555 = true := by
  decide +kernel

end Collatz
