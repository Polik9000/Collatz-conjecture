import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 956..959
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs113_956 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_956 = true := by
  decide +kernel

theorem certs113_957 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_957 = true := by
  decide +kernel

theorem certs113_958 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_958 = true := by
  decide +kernel

theorem certs113_959 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_959 = true := by
  decide +kernel

end Collatz
