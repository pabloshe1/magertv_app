import 'package:flutter_test/flutter_test.dart';
import 'package:magertv_app/app/core/utils/validators.dart';
import 'package:magertv_app/app/data/models/show_model.dart';

void main() {
  test('stripHtml membersihkan tag HTML dari sinopsis TVMaze', () {
    expect(ShowModel.stripHtml('<p>Halo <b>dunia</b></p>'), 'Halo dunia');
    expect(ShowModel.stripHtml(''), '-');
  });

  test('validasi email dan sandi sesuai rubrik', () {
    expect(Validators.email('abc'), isNotNull);
    expect(Validators.email('a@b.co'), isNull);
    expect(Validators.password('123'), isNotNull);
    expect(Validators.password('123456'), isNull);
    expect(Validators.confirm('123456', '123456'), isNull);
    expect(Validators.confirm('123457', '123456'), isNotNull);
  });
}
