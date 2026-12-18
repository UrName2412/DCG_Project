:- encoding(utf8).

test_case(t04, ['an', 'tìm', 'báo', 'tại', 'nhà'],
    [s(np(pn('an')),
       vp(v('tìm'), np(n('báo')), pp(p('tại'), np(n('nhà'))))),
     s(np(pn('an')),
       vp(v('tìm'), np(n('báo'))),
       pp(p('tại'), np(n('nhà'))))]).

test_case(t05, ['tối qua', ',', 'lan', 'xem', 'tạp chí', 'ở', 'thư viện'],
    [s(advp_time('tối qua'), ',',
       np(pn('lan')),
       vp(v('xem'), np(n('tạp chí')), pp(p('ở'), np(n('thư viện'))))),
     s(advp_time('tối qua'), ',',
       np(pn('lan')),
       vp(v('xem'), np(n('tạp chí'))),
       pp(p('ở'), np(n('thư viện'))))]).

test_case(t06, ['giảng viên', 'không', 'làm việc', 'trong', 'lớp'],
    [s(np(n('giảng viên')),
       vp(neg('không'), v('làm việc'), pp(p('trong'), np(n('lớp'))))),
     s(np(n('giảng viên')),
       vp(neg('không'), v('làm việc')),
       pp(p('trong'), np(n('lớp'))))]).

test_case(t07, ['nam', 'mượn', 'tờ', 'sách'], []).
test_case(t08, ['nam', 'mượn', 'tờ', 'báo'],
    [s(np(pn('nam')),
       vp(v('mượn'), np(un('tờ'), n('báo'))))]).

test_case(t09, ['an', 'không', 'nghỉ', 'bài'], []).
test_case(t10, ['an', 'không', 'nộp', 'bài'],
    [s(np(pn('an')),
       vp(neg('không'), v('nộp'), np(n('bài'))))]).

test_case(t11, ['lan', 'đang', 'mỉm cười', 'sách'], []).
test_case(t12, ['lan', 'đang', 'tìm', 'sách'],
    [s(np(pn('lan')),
       vp(advp(adv('đang')), v('tìm'), np(n('sách'))))]).
