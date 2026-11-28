// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

@TestOn('browser')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart';
import 'package:google_sign_in_web/google_sign_in_web.dart';

void main() {
  test('interactive authentication rejects per-call nonce on web', () async {
    final plugin = GoogleSignInPlugin(debugOverrideLoader: true);
    expect(plugin.supportsAuthenticate(), isFalse);
    for (final nonce in <String?>[null, 'first-fixture', 'second-fixture']) {
      await expectLater(
        plugin.authenticate(AuthenticateParameters(nonce: nonce)),
        throwsUnimplementedError,
      );
    }
  });
}
