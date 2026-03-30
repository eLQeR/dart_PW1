import 'dart:math';

class Task1Input {
  final double hp, cp, sp, np, op, wp, ap;
  Task1Input({required this.hp, required this.cp, required this.sp, required this.np,
    required this.op, required this.wp, required this.ap});

  String? validate() {
    if (hp < 0 || cp < 0 || sp < 0 || np < 0 || op < 0 || wp < 0 || ap < 0) return 'Всі значення мають бути невід\'ємними';
    if (wp >= 100) return 'Wp має бути < 100%';
    if (wp + ap >= 100) return 'Wp + Ap має бути < 100%';
    final sum = hp + cp + sp + np + op + wp + ap;
    if (sum > 100.5) return 'Сума компонентів (${sum.toStringAsFixed(1)}%) перевищує 100%';
    return null;
  }

  factory Task1Input.fromJson(Map<String, dynamic> j) => Task1Input(
    hp: (j['hp'] as num).toDouble(), cp: (j['cp'] as num).toDouble(),
    sp: (j['sp'] as num).toDouble(), np: (j['np'] as num).toDouble(),
    op: (j['op'] as num).toDouble(), wp: (j['wp'] as num).toDouble(),
    ap: (j['ap'] as num).toDouble(),
  );
}

class Task1Result {
  final double kpc, kpg;
  final double hc, cc, sc, nc, oc, ac;
  final double hg, cg, sg, ng, og;
  final double qrnKj, qrnMj, qdi, qdafi;

  Task1Result({required this.kpc, required this.kpg,
    required this.hc, required this.cc, required this.sc, required this.nc, required this.oc, required this.ac,
    required this.hg, required this.cg, required this.sg, required this.ng, required this.og,
    required this.qrnKj, required this.qrnMj, required this.qdi, required this.qdafi});

  Map<String, dynamic> toJson() => {
    'kpc': kpc, 'kpg': kpg,
    'hc': hc, 'cc': cc, 'sc': sc, 'nc': nc, 'oc': oc, 'ac': ac,
    'hg': hg, 'cg': cg, 'sg': sg, 'ng': ng, 'og': og,
    'qrnKj': qrnKj, 'qrnMj': qrnMj, 'qdi': qdi, 'qdafi': qdafi,
  };
}

Task1Result calcTask1(Task1Input i) {
  final kpc = 100.0 / (100.0 - i.wp);
  final kpg = 100.0 / (100.0 - i.wp - i.ap);
  final qrnKj = 339 * i.cp + 1030 * i.hp - 108.8 * (i.op - i.sp) - 25 * i.wp;
  final qrnMj = qrnKj / 1000.0;
  final qdi = (qrnMj + 0.025 * i.wp) * 100.0 / (100.0 - i.wp);
  final qdafi = (qrnMj + 0.025 * i.wp) * 100.0 / (100.0 - i.wp - i.ap);
  return Task1Result(
    kpc: kpc, kpg: kpg,
    hc: i.hp * kpc, cc: i.cp * kpc, sc: i.sp * kpc, nc: i.np * kpc, oc: i.op * kpc, ac: i.ap * kpc,
    hg: i.hp * kpg, cg: i.cp * kpg, sg: i.sp * kpg, ng: i.np * kpg, og: i.op * kpg,
    qrnKj: qrnKj, qrnMj: qrnMj, qdi: qdi, qdafi: qdafi,
  );
}

class Task2Input {
  final double cg, hg, og, sg, qdafi, wr, ad, v;
  Task2Input({required this.cg, required this.hg, required this.og, required this.sg,
    required this.qdafi, required this.wr, required this.ad, required this.v});

  String? validate() {
    if (cg < 0 || hg < 0 || og < 0 || sg < 0) return 'Компоненти мають бути >= 0';
    if (qdafi < 0) return 'Qdafi має бути >= 0';
    if (wr < 0 || wr >= 100) return 'Wr має бути 0..100%';
    if (ad < 0 || ad > 100) return 'Ad має бути 0..100%';
    return null;
  }

  factory Task2Input.fromJson(Map<String, dynamic> j) => Task2Input(
    cg: (j['cg'] as num).toDouble(), hg: (j['hg'] as num).toDouble(),
    og: (j['og'] as num).toDouble(), sg: (j['sg'] as num).toDouble(),
    qdafi: (j['qdafi'] as num).toDouble(), wr: (j['wr'] as num).toDouble(),
    ad: (j['ad'] as num).toDouble(), v: (j['v'] as num).toDouble(),
  );
}

class Task2Result {
  final double cr, hr, or2, sr, ar, vr, qri;
  Task2Result({required this.cr, required this.hr, required this.or2, required this.sr,
    required this.ar, required this.vr, required this.qri});

  Map<String, dynamic> toJson() => {
    'cr': cr, 'hr': hr, 'or': or2, 'sr': sr, 'ar': ar, 'vr': vr, 'qri': qri,
  };
}

Task2Result calcTask2(Task2Input i) {
  final ar = i.ad * (100.0 - i.wr) / 100.0;
  final k = (100.0 - i.wr - ar) / 100.0;
  final qri = i.qdafi * k - 0.025 * i.wr;
  return Task2Result(
    cr: i.cg * k, hr: i.hg * k, or2: i.og * k, sr: i.sg * k,
    ar: ar, vr: i.v * (100.0 - i.wr) / 100.0, qri: qri,
  );
}
