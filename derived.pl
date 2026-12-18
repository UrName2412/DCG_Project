:- encoding(utf8).


% 1. Phép biến đổi subst (Thay thế 1 mục từ cùng lớp, giữ nguyên ràng buộc)


% s01 -> s01_subst: Lan đang mỉm cười -> Lan đang làm việc
derived('s01_subst', 's01', subst,
        ['lan', 'đang', 'làm việc'],
        [s(np(pn('lan')), vp(advp(adv('đang')), v('làm việc')))]).

% s04 -> s04_subst: Minh mượn hai cuốn sách mới -> Minh mượn hai cuốn tạp chí mới
% (unit_for('cuốn', 'tạp chí') hợp lệ trong lexicon.pl)
derived('s04_subst', 's04', subst,
        ['minh', 'mượn', 'hai', 'cuốn', 'tạp chí', 'mới'],
        [s(np(pn('minh')), vp(v('mượn'), np(det(cd('hai')), np(np(un('cuốn'), n('tạp chí')), adjp(adj('mới'))))))]).

% s13 -> s13_subst: Lan không đọc sách -> Lan chưa đọc sách
derived('s13_subst', 's13', subst,
        ['lan', 'chưa', 'đọc', 'sách'],
        [s(np(pn('lan')), vp(neg('chưa'), v('đọc'), np(n('sách'))))]).


% 2. Phép biến đổi neg (Thêm neg('không') hoặc neg('chưa') trước v(V) đứng đầu VP)

% s04 -> s04_neg: Minh mượn hai cuốn sách mới -> Minh chưa mượn hai cuốn sách mới
derived('s04_neg', 's04', neg,
        ['minh', 'chưa', 'mượn', 'hai', 'cuốn', 'sách', 'mới'],
        [s(np(pn('minh')), vp(neg('chưa'), v('mượn'), np(det(cd('hai')), np(np(un('cuốn'), n('sách')), adjp(adj('mới'))))))]).

% s17 -> s17_neg: Sinh viên này mượn một cuốn sách -> Sinh viên này không mượn một cuốn sách
derived('s17_neg', 's17', neg,
        ['sinh viên', 'này', 'không', 'mượn', 'một', 'cuốn', 'sách'],
        [s(np(n('sinh viên'), dem('này')), vp(neg('không'), v('mượn'), np(det(cd('một')), np(un('cuốn'), n('sách')))))]).

% s19 -> s19_neg: Tuần trước, Minh trả tạp chí -> Tuần trước, Minh chưa trả tạp chí
derived('s19_neg', 's19', neg,
        ['tuần trước', ',', 'minh', 'chưa', 'trả', 'tạp chí'],
        [s(advp_time('tuần trước'), ',', np(pn('minh')), vp(neg('chưa'), v('trả'), np(n('tạp chí'))))]).


% 3. Phép biến đổi time (Thêm trạng ngữ chỉ thời gian và ',' vào đầu câu)

% s01 -> s01_time: Lan đang mỉm cười -> Sáng nay, Lan đang mỉm cười
derived('s01_time', 's01', time,
        ['sáng nay', ',', 'lan', 'đang', 'mỉm cười'],
        [s(advp_time('sáng nay'), ',', np(pn('lan')), vp(advp(adv('đang')), v('mỉm cười')))]).

% s05 -> s05_time: Hoa đã trả sách -> Hôm qua, Hoa đã trả sách
derived('s05_time', 's05', time,
        ['hôm qua', ',', 'hoa', 'đã', 'trả', 'sách'],
        [s(advp_time('hôm qua'), ',', np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'))))]).

% s13 -> s13_time: Lan không đọc sách -> Tối qua, Lan không đọc sách
derived('s13_time', 's13', time,
        ['tối qua', ',', 'lan', 'không', 'đọc', 'sách'],
        [s(advp_time('tối qua'), ',', np(pn('lan')), vp(neg('không'), v('đọc'), np(n('sách'))))]).


% 4. Phép biến đổi loc (Thêm cụm giới từ chỉ nơi chốn vào cuối câu -> 2 cây chuẩn)

% s02 -> s02_loc: Các sinh viên đang làm bài -> Các sinh viên đang làm bài ở lớp
derived('s02_loc', 's02', loc,
        ['các', 'sinh viên', 'đang', 'làm', 'bài', 'ở', 'lớp'],
        [s(np(det('các'), np(n('sinh viên'))), vp(advp(adv('đang')), v('làm'), np(n('bài')), pp(p('ở'), np(n('lớp'))))),
         s(np(det('các'), np(n('sinh viên'))), vp(advp(adv('đang')), v('làm'), np(n('bài'))), pp(p('ở'), np(n('lớp'))))]).

% s14 -> s14_loc: Minh chưa trả sách -> Minh chưa trả sách tại thư viện
derived('s14_loc', 's14', loc,
        ['minh', 'chưa', 'trả', 'sách', 'tại', 'thư viện'],
        [s(np(pn('minh')), vp(neg('chưa'), v('trả'), np(n('sách')), pp(p('tại'), np(n('thư viện'))))),
         s(np(pn('minh')), vp(neg('chưa'), v('trả'), np(n('sách'))), pp(p('tại'), np(n('thư viện'))))]).

% s16 -> s16_loc: Hôm nay, Nam nghỉ -> Hôm nay, Nam nghỉ ở nhà
derived('s16_loc', 's16', loc,
        ['hôm nay', ',', 'nam', 'nghỉ', 'ở', 'nhà'],
        [s(advp_time('hôm nay'), ',', np(pn('nam')), vp(v('nghỉ'), pp(p('ở'), np(n('nhà'))))),
         s(advp_time('hôm nay'), ',', np(pn('nam')), vp(v('nghỉ')), pp(p('ở'), np(n('nhà'))))]).


% 5. Phép biến đổi dem (Thêm chỉ định từ 'này' hoặc 'đó' vào cụm danh từ tân ngữ)

% s05 -> s05_dem: Hoa đã trả sách -> Hoa đã trả sách đó
derived('s05_dem', 's05', dem,
        ['hoa', 'đã', 'trả', 'sách', 'đó'],
        [s(np(pn('hoa')), vp(advp(adv('đã')), v('trả'), np(n('sách'), dem('đó'))))]).

% s19 -> s19_dem: Tuần trước, Minh trả tạp chí -> Tuần trước, Minh trả tạp chí này
derived('s19_dem', 's19', dem,
        ['tuần trước', ',', 'minh', 'trả', 'tạp chí', 'này'],
        [s(advp_time('tuần trước'), ',', np(pn('minh')), vp(v('trả'), np(n('tạp chí'), dem('này'))))]).

% s20 -> s20_dem: Nam không mượn tờ báo -> Nam không mượn tờ báo đó
derived('s20_dem', 's20', dem,
        ['nam', 'không', 'mượn', 'tờ', 'báo', 'đó'],
        [s(np(pn('nam')), vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), dem('đó'))))]).


% 6. Phép biến đổi adjp (Thêm cụm tính từ vào cụm danh từ tân ngữ)


% s02 -> s02_adjp: Các sinh viên đang làm bài -> Các sinh viên đang làm bài khó
derived('s02_adjp', 's02', adjp,
        ['các', 'sinh viên', 'đang', 'làm', 'bài', 'khó'],
        [s(np(det('các'), np(n('sinh viên'))), vp(advp(adv('đang')), v('làm'), np(n('bài'), adjp(adj('khó')))))]).

% s14 -> s14_adjp: Minh chưa trả sách -> Minh chưa trả sách cũ
derived('s14_adjp', 's14', adjp,
        ['minh', 'chưa', 'trả', 'sách', 'cũ'],
        [s(np(pn('minh')), vp(neg('chưa'), v('trả'), np(n('sách'), adjp(adj('cũ')))))]).

% s20 -> s20_adjp: Nam không mượn tờ báo -> Nam không mượn tờ báo mới
derived('s20_adjp', 's20', adjp,
        ['nam', 'không', 'mượn', 'tờ', 'báo', 'mới'],
        [s(np(pn('nam')), vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), adjp(adj('mới')))))]).