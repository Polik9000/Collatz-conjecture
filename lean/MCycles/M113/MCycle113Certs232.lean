import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 924..927
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_924 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_924 = true := by
  decide +kernel

theorem certs113_925 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_925 = true := by
  decide +kernel

theorem certs113_926 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_926 = true := by
  decide +kernel

theorem certs113_927 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_927 = true := by
  decide +kernel

end Collatz
