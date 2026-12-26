"""Search for loops s ->+ u s v (certificate of non-termination) by bounded BFS."""
def find_loop(rules, starts, max_depth=40, max_states=200000):
    from collections import deque
    for s0 in starts:
        # BFS from s0, keep parent to reconstruct
        q = deque([(s0, 0)]); par = {s0: None}
        while q and len(par) < max_states:
            s, dep = q.popleft()
            if dep >= max_depth: continue
            for l, r in rules:
                i = s.find(l)
                while i != -1:
                    t = s[:i] + r + s[i+len(l):]
                    if s0 in t:
                        path = [t]; x = s
                        while x is not None: path.append(x); x = par[x]
                        return s0, path[::-1]
                    if t not in par:
                        par[t] = s; q.append((t, dep+1))
                    i = s.find(l, i+1)
    return None
