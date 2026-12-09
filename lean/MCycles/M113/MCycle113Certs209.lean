import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 832..835
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_832 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_832 = true := by
  decide +kernel

theorem certs113_833 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_833 = true := by
  decide +kernel

theorem certs113_834 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_834 = true := by
  decide +kernel

theorem certs113_835 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_835 = true := by
  decide +kernel

end Collatz
