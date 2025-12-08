
public fun part1() {
    _file = fopen("input.txt", "r");
    _lines = readlines(_file);
    fclose(_file);

    _splits = 0Q;

    _beams = [scan(_lines[0], 'S')];
    for (_i = 1; _i < size(_lines); ++_i) {
        _line = _lines[_i];
        
        _newBeams = [];
        for (_j = 0; _j < size(_beams); ++_j) {
            _beam = _beams[_j];

            _c = extract(_beam, 1, _line);
            if (_c == '.') {
                _newBeams = [_newBeams, _beam];
            }
            else if (_c == '^') {
                ++_splits;
                _newBeams = [_newBeams, _beam - 1, _beam + 1];
            }
        }
        _beams = sortval(union(_newBeams));
    }

    return(_splits);
}