import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 676..679
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_676 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_676 = true := by
  decide +kernel

theorem certs113_677 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_677 = true := by
  decide +kernel

theorem certs113_678 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_678 = true := by
  decide +kernel

theorem certs113_679 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_679 = true := by
  decide +kernel

end Collatz
