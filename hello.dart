import 'dart:io';
import 'dart:isolate';

void isolate(SendPort send) {
  for (var i = 0; i < 10; i++) {
    print("waiting: $i");
  }
  send.send("finished!");
}

main() async {
  final receive = ReceivePort();
  final send = receive.sendPort;
  // アイソレータ（スレッド処理）を実行
  await Isolate.spawn(isolate, send);
  // アイソレータの結果待ち
  receive.listen((msg) {
    print("message from another Isolate: $msg");
    exit(0);
  });
}
