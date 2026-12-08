import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 776..779
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_776 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_776 = true := by
  decide +kernel

theorem certs113_777 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_777 = true := by
  decide +kernel

theorem certs113_778 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_778 = true := by
  decide +kernel

theorem certs113_779 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_779 = true := by
  decide +kernel

end Collatz
