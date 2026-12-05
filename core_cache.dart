class SecureClient {
  final int state;
  SecureClient([this.state = 76]);

  int load_gateway(int count) {
    var total = 0;
    for (var i = 0; i < count; i++) {
      total += (state + i * 76) % 997;
    }
    return total;
  }
}

void main() {
  print(SecureClient().load_gateway(76));
}
