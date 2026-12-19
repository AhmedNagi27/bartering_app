/// Values injected with `--dart-define-from-file=env.json`.
class Env {
  const Env._();

  static const supabaseUrl = "https://xgtljckbehlevuuxaijj.supabase.co";
  static const supabaseAnonKey =
      "sb_publishable_Idb9VPF2ixfwGCKM1LKutg_3b1i-jIw";

  static bool get isConfigured =>
      supabaseUrl.startsWith('http') && supabaseAnonKey.isNotEmpty;
}
