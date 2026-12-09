import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 984..987
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_984 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_984 = true := by
  decide +kernel

theorem certs113_985 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_985 = true := by
  decide +kernel

theorem certs113_986 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_986 = true := by
  decide +kernel

theorem certs113_987 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_987 = true := by
  decide +kernel

end Collatz
