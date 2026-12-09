import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 784..787
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_784 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_784 = true := by
  decide +kernel

theorem certs113_785 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_785 = true := by
  decide +kernel

theorem certs113_786 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_786 = true := by
  decide +kernel

theorem certs113_787 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_787 = true := by
  decide +kernel

end Collatz
