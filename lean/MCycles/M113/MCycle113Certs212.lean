import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 844..847
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_844 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_844 = true := by
  decide +kernel

theorem certs113_845 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_845 = true := by
  decide +kernel

theorem certs113_846 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_846 = true := by
  decide +kernel

theorem certs113_847 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_847 = true := by
  decide +kernel

end Collatz
