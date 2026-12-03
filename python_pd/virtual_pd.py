import socket
import threading
import time

HOST = "127.0.0.1"
PORT = 3456
PD_ADDR = 0x00  # 對應 main.c 中 pd_info[0].address = 0

card_queue = []
queue_lock = threading.Lock()


def osdp_crc16(data: bytes) -> int:
    crc = 0x1D0F
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            if crc & 0x8000:
                crc = ((crc << 1) ^ 0x1021) & 0xFFFF
            else:
                crc = (crc << 1) & 0xFFFF
    return crc


def build_reply(addr: int, seq: int, reply_code: int, payload: bytes = b"") -> bytes:
    total_len = 8 + len(payload)
    ctrl = 0x04 | (seq & 0x03)  # 0x04 = 使用 CRC16
    header = bytes([
        0x53,
        addr | 0x80,  # PD 回覆封包的最高位元 (0x80) 必須為 1
        total_len & 0xFF,
        (total_len >> 8) & 0xFF,
        ctrl,
        reply_code,
    ]) + payload
    crc = osdp_crc16(header)
    return header + bytes([crc & 0xFF, (crc >> 8) & 0xFF])


def input_thread():
    while True:
        input()
        with queue_lock:
            # 模擬 26-bit Wiegand 刷卡：原始卡號 0x0123456 (十進位 1193046)
            # 26-bit 左對齊佔 4 bytes，低 6 位元補零 -> 0x0123456 << 6 = 0x048D1580
            raw_payload = bytes([
                0x00,        # Reader 0
                0x00,        # Format: OSDP_CARD_FMT_RAW_WIEGAND
                26, 0x00,    # Bit length: 26 bits
                0x04, 0x8D, 0x15, 0x80
            ])
            card_queue.append(raw_payload)
        print("[Virtual PD] 已排入模擬刷卡事件 (26-bit Wiegand, 預期十進位卡號: 1193046)")


def main():
    threading.Thread(target=input_thread, daemon=True).start()
    print(f"[Virtual PD] 連線至 Renode {HOST}:{PORT} ...")

    with socket.create_connection((HOST, PORT), timeout=10) as sock:
        sock.settimeout(None)
        print("[Virtual PD] Connected！Press Enter to trig a card event。\n")
        rx_buf = bytearray()

        while True:
            chunk = sock.recv(256)
            if not chunk:
                print("[Virtual PD] 連線中斷")
                break
            rx_buf.extend(chunk)

            while len(rx_buf) >= 8:
                # 略過 RS-485 匯流排前導 0xFF 標記位元組
                if rx_buf[0] != 0x53:
                    del rx_buf[0]
                    continue

                pkt_len = rx_buf[2] | (rx_buf[3] << 8)
                if pkt_len < 8 or pkt_len > 512:
                    del rx_buf[0]
                    continue
                if len(rx_buf) < pkt_len:
                    break  # 等待剩餘封包資料

                pkt = bytes(rx_buf[:pkt_len])
                del rx_buf[:pkt_len]

                addr = pkt[1]
                seq = pkt[4] & 0x03
                cmd = pkt[5]

                if addr != PD_ADDR:
                    continue

                if cmd == 0x61:  # osdp_ID -> 回覆 osdp_PDID (0x45)
                    pdid = bytes([
                        0x00, 0x11, 0x22,        # Vendor Code
                        0x01,                    # Model
                        0x01,                    # Version
                        0x04, 0x03, 0x02, 0x01,  # Serial Number
                        0x01, 0x00, 0x00,        # Firmware v1.0.0
                    ])
                    sock.sendall(build_reply(addr, seq, 0x45, pdid))
                    print("[Virtual PD] 收到 osdp_ID (0x61) -> 回覆 osdp_PDID")

                elif cmd == 0x62:  # osdp_CAP -> 回覆 osdp_PDCAP (0x46)
                    pdcap = bytes([
                        0x03, 0x01, 0x01,  # Card Data Format
                        0x04, 0x02, 0x02,  # Reader LED Control
                        0x08, 0x01, 0x01,  # CRC-16 Support
                    ])
                    sock.sendall(build_reply(addr, seq, 0x46, pdcap))
                    print("[Virtual PD] 收到 osdp_CAP (0x62) -> 回覆 osdp_PDCAP")

                elif cmd == 0x60:  # osdp_POLL
                    with queue_lock:
                        card_data = card_queue.pop(0) if card_queue else None

                    if card_data:
                        sock.sendall(build_reply(addr, seq, 0x50, card_data))  # osdp_RAW
                        print("[Virtual PD] 收到 osdp_POLL -> 送出刷卡封包 osdp_RAW (0x50)")
                    else:
                        sock.sendall(build_reply(addr, seq, 0x40))  # osdp_ACK

                elif cmd == 0x69:  # osdp_LED
                    sock.sendall(build_reply(addr, seq, 0x40))  # osdp_ACK
                    print("[Virtual PD] 收到 osdp_LED (0x69) -> 回覆 osdp_ACK")

                else:
                    sock.sendall(build_reply(addr, seq, 0x40))


if __name__ == "__main__":
    main()