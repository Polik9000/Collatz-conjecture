import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 720..723
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_720 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_720 = true := by
  decide +kernel

theorem certs113_721 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_721 = true := by
  decide +kernel

theorem certs113_722 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_722 = true := by
  decide +kernel

theorem certs113_723 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_723 = true := by
  decide +kernel

end Collatz
