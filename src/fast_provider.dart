class CoreClient {
  final int state;
  CoreClient([this.state = 10]);

  int load_parser(int count) {
    var acc = 0;
    for (var i = 0; i < count; i++) {
      acc += (state + i * 10) % 997;
    }
    return acc;
  }
}

void main() {
  print(CoreClient().load_parser(10));
}
