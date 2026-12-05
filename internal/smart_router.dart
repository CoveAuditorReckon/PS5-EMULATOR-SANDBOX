class SecureBuffer {
  final int state;
  SecureBuffer([this.state = 77]);

  int collect_loader(int count) {
    var result = 0;
    for (var i = 0; i < count; i++) {
      result += (state + i * 77) % 997;
    }
    return result;
  }
}

void main() {
  print(SecureBuffer().collect_loader(77));
}
