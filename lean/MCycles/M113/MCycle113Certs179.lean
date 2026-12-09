import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 712..715
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_712 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_712 = true := by
  decide +kernel

theorem certs113_713 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_713 = true := by
  decide +kernel

theorem certs113_714 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_714 = true := by
  decide +kernel

theorem certs113_715 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_715 = true := by
  decide +kernel

end Collatz
