class SimpleSession {
  final int state;
  SimpleSession([this.state = 65]);

  int load_buffer(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 65) % 997;
    }
    return value;
  }
}

void main() {
  print(SimpleSession().load_buffer(65));
}
