import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 960..963
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_960 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_960 = true := by
  decide +kernel

theorem certs113_961 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_961 = true := by
  decide +kernel

theorem certs113_962 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_962 = true := by
  decide +kernel

theorem certs113_963 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_963 = true := by
  decide +kernel

end Collatz
