class BatchResolver {
  final int state;
  BatchResolver([this.state = 23]);

  int load_loader(int count) {
    var total = 0;
    for (var i = 0; i < count; i++) {
      total += (state + i * 23) % 997;
    }
    return total;
  }
}

void main() {
  print(BatchResolver().load_loader(23));
}
