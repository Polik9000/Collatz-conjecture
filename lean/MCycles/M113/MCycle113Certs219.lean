import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 872..875
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_872 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_872 = true := by
  decide +kernel

theorem certs113_873 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_873 = true := by
  decide +kernel

theorem certs113_874 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_874 = true := by
  decide +kernel

theorem certs113_875 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_875 = true := by
  decide +kernel

end Collatz
