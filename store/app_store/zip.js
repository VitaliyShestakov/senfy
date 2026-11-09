/* Local ZIP reader/writer, no network dependencies. Exports use ZIP STORE.
 * Imports support STORE and DEFLATE through the browser's DecompressionStream.
 * Written for the Senfy offline artwork catalog; ZIP64 and encryption are rejected.
 */
'use strict';
window.SenfyZip = (() => {
  const encoder = new TextEncoder();
  const decoder = new TextDecoder('utf-8', { fatal: true });
  const table = new Uint32Array(256);
  for (let n = 0; n < 256; n++) {
    let value = n;
    for (let bit = 0; bit < 8; bit++) value = (value & 1) ? 0xedb88320 ^ (value >>> 1) : value >>> 1;
    table[n] = value >>> 0;
  }
  function crc32(bytes) {
    let crc = 0xffffffff;
    for (const byte of bytes) crc = table[(crc ^ byte) & 255] ^ (crc >>> 8);
    return (crc ^ 0xffffffff) >>> 0;
  }
  function safePath(name) {
    if (!name || name.includes('\\') || name.startsWith('/') || name.includes('\0') || /^[a-z]:/i.test(name)) throw new Error('Недопустимый путь в архиве');
    const parts = name.split('/');
    if (parts.some(part => part === '..' || part === '.')) throw new Error('Недопустимый путь в архиве');
    return name;
  }
  function header(size) { return new DataView(new ArrayBuffer(size)); }
  async function create(entries) {
    if (entries.length > 3000) throw new Error('Слишком много файлов в архиве');
    const localParts = [];
    const centralParts = [];
    const names = new Set();
    let offset = 0;
    let centralSize = 0;
    for (const entry of entries) {
      const name = safePath(entry.name);
      if (names.has(name)) throw new Error('Повторяющийся файл: ' + name);
      names.add(name);
      const filename = encoder.encode(name);
      const bytes = new Uint8Array(await entry.blob.arrayBuffer());
      if (bytes.length > 0xffffffff || offset + bytes.length > 0xffffffff) throw new Error('Архив слишком большой');
      const crc = crc32(bytes);
      const local = header(30);
      local.setUint32(0, 0x04034b50, true);
      local.setUint16(4, 20, true);
      local.setUint16(6, 0x0800, true);
      local.setUint16(12, 33, true);
      local.setUint32(14, crc, true);
      local.setUint32(18, bytes.length, true);
      local.setUint32(22, bytes.length, true);
      local.setUint16(26, filename.length, true);
      localParts.push(local.buffer, filename, bytes);
      const central = header(46);
      central.setUint32(0, 0x02014b50, true);
      central.setUint16(4, 20, true);
      central.setUint16(6, 20, true);
      central.setUint16(8, 0x0800, true);
      central.setUint16(14, 33, true);
      central.setUint32(16, crc, true);
      central.setUint32(20, bytes.length, true);
      central.setUint32(24, bytes.length, true);
      central.setUint16(28, filename.length, true);
      central.setUint32(42, offset, true);
      centralParts.push(central.buffer, filename);
      centralSize += 46 + filename.length;
      offset += 30 + filename.length + bytes.length;
    }
    const end = header(22);
    end.setUint32(0, 0x06054b50, true);
    end.setUint16(8, entries.length, true);
    end.setUint16(10, entries.length, true);
    end.setUint32(12, centralSize, true);
    end.setUint32(16, offset, true);
    return new Blob([...localParts, ...centralParts, end.buffer], { type: 'application/zip' });
  }
  async function read(blob) {
    if (blob.size > 512 * 1024 * 1024) throw new Error('ZIP больше 512 МБ');
    const buffer = await blob.arrayBuffer();
    const view = new DataView(buffer);
    let end = buffer.byteLength - 22;
    const earliest = Math.max(0, end - 65535);
    while (end >= earliest && view.getUint32(end, true) !== 0x06054b50) end--;
    if (end < earliest) throw new Error('Не удалось прочитать ZIP');
    if (view.getUint16(end + 4, true) || view.getUint16(end + 6, true)) throw new Error('Многотомные ZIP не поддерживаются');
    const count = view.getUint16(end + 10, true);
    const centralSize = view.getUint32(end + 12, true);
    let cursor = view.getUint32(end + 16, true);
    if (count > 3000 || count === 65535 || cursor + centralSize > end) throw new Error('Некорректный или слишком большой ZIP');
    const files = new Map();
    let total = 0;
    for (let index = 0; index < count; index++) {
      if (cursor + 46 > end || view.getUint32(cursor, true) !== 0x02014b50) throw new Error('Повреждён ZIP');
      const flags = view.getUint16(cursor + 8, true);
      const method = view.getUint16(cursor + 10, true);
      const expectedCrc = view.getUint32(cursor + 16, true);
      const compressed = view.getUint32(cursor + 20, true);
      const size = view.getUint32(cursor + 24, true);
      const nameLength = view.getUint16(cursor + 28, true);
      const extraLength = view.getUint16(cursor + 30, true);
      const commentLength = view.getUint16(cursor + 32, true);
      const position = view.getUint32(cursor + 42, true);
      if (cursor + 46 + nameLength + extraLength + commentLength > end) throw new Error('Повреждены пути ZIP');
      const name = safePath(decoder.decode(new Uint8Array(buffer, cursor + 46, nameLength)));
      cursor += 46 + nameLength + extraLength + commentLength;
      if (name.endsWith('/')) continue;
      total += size;
      if (flags & 1 || ![0, 8].includes(method)) throw new Error('Зашифрованный или неподдерживаемый ZIP');
      if (size > 128 * 1024 * 1024 || total > 512 * 1024 * 1024) throw new Error('Распакованный ZIP слишком большой');
      if (position + 30 > buffer.byteLength || view.getUint32(position, true) !== 0x04034b50) throw new Error('Повреждён файл ZIP');
      const dataStart = position + 30 + view.getUint16(position + 26, true) + view.getUint16(position + 28, true);
      if (dataStart + compressed > buffer.byteLength) throw new Error('Неполный файл ZIP');
      let bytes = new Uint8Array(buffer, dataStart, compressed);
      if (method === 8) {
        let decompressor;
        try { decompressor = new DecompressionStream('deflate-raw'); }
        catch { throw new Error('Для этого ZIP нужен современный браузер — либо распакуйте архив и выберите папку'); }
        const reader = new Blob([bytes]).stream().pipeThrough(decompressor).getReader();
        const chunks = [];
        let actualSize = 0;
        try {
          while (true) {
            const result = await reader.read();
            if (result.done) break;
            actualSize += result.value.byteLength;
            if (actualSize > size) { await reader.cancel(); throw new Error('Некорректный размер файла ZIP'); }
            chunks.push(result.value);
          }
        } finally { reader.releaseLock(); }
        bytes = new Uint8Array(await new Blob(chunks).arrayBuffer());
      }
      if (bytes.length !== size || crc32(bytes) !== expectedCrc) throw new Error('Повреждён файл: ' + name);
      if (files.has(name)) throw new Error('Повторяющийся файл: ' + name);
      files.set(name, new Blob([bytes]));
    }
    return files;
  }
  return { create, read };
})();
