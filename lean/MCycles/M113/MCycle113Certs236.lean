import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 940..943
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_940 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_940 = true := by
  decide +kernel

theorem certs113_941 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_941 = true := by
  decide +kernel

theorem certs113_942 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_942 = true := by
  decide +kernel

theorem certs113_943 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_943 = true := by
  decide +kernel

end Collatz
