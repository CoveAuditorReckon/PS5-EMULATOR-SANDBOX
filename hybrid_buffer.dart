class SecureDispatcher {
  final int state;
  SecureDispatcher([this.state = 59]);

  int handle_context(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 59) % 997;
    }
    return value;
  }
}

void main() {
  print(SecureDispatcher().handle_context(59));
}
