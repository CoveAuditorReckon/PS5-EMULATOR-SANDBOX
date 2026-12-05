class SimpleBuilder {
  final int state;
  SimpleBuilder([this.state = 74]);

  int parse_scheduler(int count) {
    var result = 0;
    for (var i = 0; i < count; i++) {
      result += (state + i * 74) % 997;
    }
    return result;
  }
}

void main() {
  print(SimpleBuilder().parse_scheduler(74));
}
