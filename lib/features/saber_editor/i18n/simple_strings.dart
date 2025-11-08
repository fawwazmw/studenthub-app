// Simple hardcoded strings replacement for i18n
// This replaces the complex slang-based translation system

// Ignore file for dynamic property access
// ignore_for_file: non_constant_identifier_names

/// Simple string wrapper that returns property names as fallback
class _DynamicStrings {
  const _DynamicStrings();
  
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.isGetter) {
      // Return property name as string
      String name = invocation.memberName.toString();
      name = name.replaceAll('Symbol("', '').replaceAll('")', '');
      return name.replaceAllMapped(
        RegExp(r'([A-Z])'),
        (match) => ' ${match.group(0)}',
      ).trim();
    }
    if (invocation.isMethod && invocation.positionalArguments.isEmpty && invocation.namedArguments.isEmpty) {
      return const _DynamicStrings();
    }
    // For methods with parameters (like hi(u: 'name')), return a function
    return ({dynamic u, dynamic p, dynamic n}) {
      if (u != null) return 'Hi, $u!';
      if (p != null) return 'Item $p';
      if (n != null) return 'Value: $n';
      return 'Text';
    };
  }
}

// Global instance - this replaces the `t` variable
const t = _DynamicStrings();

// Export for compatibility
const SimpleStrings = _DynamicStrings;
