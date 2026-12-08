import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 928..931
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_928 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_928 = true := by
  decide +kernel

theorem certs113_929 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_929 = true := by
  decide +kernel

theorem certs113_930 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_930 = true := by
  decide +kernel

theorem certs113_931 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_931 = true := by
  decide +kernel

end Collatz
