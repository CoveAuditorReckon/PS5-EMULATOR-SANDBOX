class SmartController {
  final int state;
  SmartController([this.state = 15]);

  int flush_buffer(int count) {
    var total = 0;
    for (var i = 0; i < count; i++) {
      total += (state + i * 15) % 997;
    }
    return total;
  }
}

void main() {
  print(SmartController().flush_buffer(15));
}
