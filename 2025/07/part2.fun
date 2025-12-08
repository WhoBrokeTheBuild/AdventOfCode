
public fun part2() {
    _file = fopen("input.txt", "r");
    _lines = readlines(_file);
    fclose(_file);

    _beams = [ [scan(_lines[0], 'S'), 1] ];

    for (_i = 1; _i < size(_lines); ++_i) {
        _line = _lines[_i];
        if (len_trim(_line) == 0) {
            break;
        }

        /* Collect all beams and their weights */

        /* Hack to prevent [[], [_beam, _weight]] => [_beam, _weight] */
        _newBeams = [[-1Q,-1Q]];
        for (_j = 0; _j < size(_beams[0]); ++_j) {
            _beam = _beams[0, _j];
            _weight = _beams[1, _j];

            _c = extract(_beam, 1, _line);
            if (_c == '.') {
                _newBeams = [_newBeams, [_beam, _weight]];
            }
            else if (_c == '^') {
                _newBeams = [_newBeams, [_beam - 1, _weight], [_beam + 1, _weight]];
            }
        }
        _beams = _newBeams[,1:*];

        /* Remove duplicates and sum weights */

        /* Hack to prevent [[], [_beam, _weight]] => [_beam, _weight] */
        _newBeams = [[-1Q,-1Q]];
        for (_j = 0; _j < size(_beams[0]); ++_j) {
            _beam = _beams[0, _j];
            _weight = _beams[1, _j];

            /* Skip duplicates, they're processed the first time they're hit */
            if (_beam is_in _newBeams[0]) {
                continue;
            }
            
            _mask = (_beams[0] == _beam);
            _newBeams = [_newBeams, [_beam, sum(_beams[1], *, _mask)]];
        }
        _beams = _newBeams[,1:*];
    }

    _count = sum(_beams[1]);

    return(_count);
}