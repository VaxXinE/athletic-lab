import 'package:flutter/material.dart';
import 'preview_components.dart';

/// Display states only. Never used to authorize operations or imply a receipt.
enum LabState { loading, empty, unknown, draft, busy, uncertain, validation,
  partial, held, timerUncertain, stale, recalculating, locked, recovery,
  maintenance, cueDenied, error }

class LabStateSurface extends StatelessWidget {
  const LabStateSurface({super.key, required this.state});
  final LabState state;

  @override
  Widget build(BuildContext context) {
    final (title, detail, tone) = switch (state) {
      LabState.loading => ('Memuat', 'Menunggu informasi.', NoticeTone.info),
      LabState.empty => ('Belum ada catatan', 'Tidak ada hasil terkonfirmasi.', NoticeTone.info),
      LabState.unknown => ('Belum diketahui', 'Tidak dianggap nol atau aman.', NoticeTone.warning),
      LabState.draft => ('Draft', 'Belum tersimpan.', NoticeTone.info),
      LabState.busy => ('Sedang diproses', 'Tunggu hasil operasi.', NoticeTone.info),
      LabState.uncertain => ('Status simpan belum pasti', 'Periksa status intent; jangan ulangi secara membabi buta.', NoticeTone.warning),
      LabState.validation => ('Input perlu diperiksa', 'Tinjau field yang bermasalah.', NoticeTone.warning),
      LabState.partial => ('Hasil sebagian', 'Data yang tidak dicatat bukan nol.', NoticeTone.info),
      LabState.held => ('Aktivitas ditahan', 'Hentikan aktivitas dan tinjau konteks.', NoticeTone.danger),
      LabState.timerUncertain => ('Waktu belum pasti', 'Tinjau waktu; tidak menebak durasi.', NoticeTone.warning),
      LabState.stale => ('Konteks berubah', 'Tinjau kembali; persetujuan lama tidak berlaku.', NoticeTone.warning),
      LabState.recalculating => ('Menghitung ulang', 'Hasil lama bukan dasar perubahan.', NoticeTone.info),
      LabState.locked => ('Terkunci', 'Akses melalui mekanisme resmi saat tersedia.', NoticeTone.warning),
      LabState.recovery => ('Pemulihan diperlukan', 'Jangan anggap penyimpanan kosong.', NoticeTone.warning),
      LabState.maintenance => ('Operasi belum selesai', 'Tunggu status yang terkonfirmasi.', NoticeTone.info),
      LabState.cueDenied => ('Cue tidak tersedia', 'Timer visual tetap dapat digunakan.', NoticeTone.info),
      LabState.error => ('Terjadi kendala', 'Periksa status sebelum melanjutkan.', NoticeTone.danger),
    };
    return Semantics(liveRegion: true, child: PreviewNotice(title: title, message: detail, tone: tone));
  }
}
