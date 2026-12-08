import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 944..947
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_944 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_944 = true := by
  decide +kernel

theorem certs113_945 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_945 = true := by
  decide +kernel

theorem certs113_946 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_946 = true := by
  decide +kernel

theorem certs113_947 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_947 = true := by
  decide +kernel

end Collatz
