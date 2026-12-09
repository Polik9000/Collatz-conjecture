import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 856..859
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_856 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_856 = true := by
  decide +kernel

theorem certs113_857 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_857 = true := by
  decide +kernel

theorem certs113_858 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_858 = true := by
  decide +kernel

theorem certs113_859 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_859 = true := by
  decide +kernel

end Collatz
