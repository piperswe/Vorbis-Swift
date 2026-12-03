"""Recover if/else and natural loops from reducible reference control flow.

Keep the explicit block dispatch for functions with overlapping branches or
multiple loop exits. Every emitted block and edge is accounted for.
"""
class ExplicitFlow(Exception):
    pass

def structured(blocks, bodies, edge, operand):
    names = list(blocks)
    end = object()
    successors = {}
    for b, instructions in blocks.items():
        term = instructions[-1]
        args = term['args']
        if term['op'] == 'br':
            successors[b] = [v[1:] for v in (args if len(args) == 1 else args[1:])]
        elif term['op'] == 'switch':
            successors[b] = [args[1][1:]] + [v[1:] for v in args[3::2]]
        else:
            successors[b] = [end]
    predecessors = {b: set() for b in names + [end]}
    for b, targets in successors.items():
        for t in targets: predecessors[t].add(b)

    def dominators(start, links):
        universe = set(names) | {end}
        result = {b: ({start} if b == start else universe.copy()) for b in universe}
        changed = True
        while changed:
            changed = False
            for b in universe - {start}:
                near = links.get(b, ())
                value = {b} | (set.intersection(*(result[t] for t in near)) if near else set())
                if result[b] != value:
                    result[b] = value
                    changed = True
        return result

    dom = dominators(names[0], predecessors)
    post = dominators(end, successors)
    loops = {}
    for b, targets in successors.items():
        for header in set(targets) & dom[b]:
            members = loops.setdefault(header, {header})
            pending = [b]
            while pending:
                n = pending.pop()
                if n not in members:
                    members.add(n)
                    pending.extend(predecessors[n])
    exits = {}
    for header, members in loops.items():
        outside = {t for b in members for t in successors[b]} - members
        if len(outside) != 1: raise ExplicitFlow
        exits[header] = outside.pop()

    lines, emitted = [], set()
    def write(level, code):
        lines.append('    ' * level + code)
    def walk(b, stop, active, level, entering=False):
        while True:
            if not entering:
                for head in reversed(active):
                    if b == head:
                        write(level, 'continue loop' + str(names.index(head)))
                        return
                    if b == exits[head]:
                        write(level, 'break loop' + str(names.index(head)))
                        return
            if b == stop or b is end: return
            if b in emitted: raise ExplicitFlow
            if b in loops and not entering:
                write(level, 'loop' + str(names.index(b)) + ': while true {')
                walk(b, exits[b], active + [b], level + 1, True)
                write(level, '}')
                b = exits[b]
                continue
            entering = False
            emitted.add(b)
            for line in bodies[b]: write(level, line)
            term = blocks[b][-1]
            args = term['args']
            targets = successors[b]
            if term['op'] in ('ret','unreachable'): return
            if len(targets) == 1:
                for line in edge(b, targets[0]): write(level, line)
                b = targets[0]
                continue
            join = max(post[b] - {b}, key=lambda n: len(post[n]))
            def arm(t):
                for line in edge(b,t): write(level + 1,line)
                walk(t, join, active, level + 1)
            if term['op'] == 'br':
                write(level, 'if ' + operand(args[0],'i1') + ' {')
                arm(targets[0])
                write(level,'} else {')
                arm(targets[1])
                write(level,'}')
            else:
                write(level,'switch ' + operand(args[0],term['from']) + ' {')
                cases = {}
                for val,t in zip(args[2::2],targets[1:]):
                    cases.setdefault(t,[]).append(val)
                for t,values in cases.items():
                    write(level,'case ' + ', '.join(values) + ':')
                    size = len(lines)
                    arm(t)
                    if size == len(lines): write(level+1,'break')
                write(level,'default:')
                size = len(lines)
                arm(targets[0])
                if size == len(lines): write(level+1,'break')
                write(level,'}')
            # An arm already emitted the break/continue at a loop boundary.
            if any(join == h or join == exits[h] for h in active): return
            b = join

    walk(names[0],end,[],1)
    if emitted != set(names): raise ExplicitFlow
    return lines
