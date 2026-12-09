import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 732..735
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_732 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_732 = true := by
  decide +kernel

theorem certs113_733 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_733 = true := by
  decide +kernel

theorem certs113_734 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_734 = true := by
  decide +kernel

theorem certs113_735 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_735 = true := by
  decide +kernel

end Collatz
