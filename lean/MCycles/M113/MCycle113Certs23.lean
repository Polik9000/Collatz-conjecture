import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 88..91
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_88 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_88 = true := by
  decide +kernel

theorem certs113_89 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_89 = true := by
  decide +kernel

theorem certs113_90 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_90 = true := by
  decide +kernel

theorem certs113_91 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_91 = true := by
  decide +kernel

end Collatz
