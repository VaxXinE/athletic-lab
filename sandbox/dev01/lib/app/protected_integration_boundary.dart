/// Nonproduction boundary, not an auth or provider capability.
enum ProtectedOperation {
  durableRead, durableWrite, nativeProof, export, restore,
  rotateKey, deleteData, resetData,
}
enum ProtectedAdmission { hold }
abstract final class ProtectedIntegrationBoundary {
  static ProtectedAdmission admission(ProtectedOperation operation) =>
      ProtectedAdmission.hold;
  static bool get providerConnected => false;
  static bool get nativeSecurityConnected => false;
  static bool get durableConfirmationAvailable => false;
}
