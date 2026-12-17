// Print an HTML file to PDF with the pre-installed Chromium (Playwright).
// Usage: node print.js in.html out.pdf "footer text" ["author"]
const fs = require('fs');
const path = require('path');
const { chromium } = require('playwright');

const [, , html, pdf, footer, author] = process.argv;
const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;');

// Chromium writes no Author; add it to the document information by an incremental update
// (a new Info object, one xref entry and a trailer that points back to the old xref).
function setAuthor(file, name) {
  const buf = fs.readFileSync(file); const s = buf.toString('latin1');
  const sx = s.lastIndexOf('startxref'); const prev = parseInt(s.slice(sx + 9).trim(), 10);
  const tr = s.slice(s.lastIndexOf('trailer'), sx);
  const size = tr.match(/\/Size (\d+)/)[1], root = tr.match(/\/Root (\d+ \d+ R)/)[1];
  const [, num, gen] = tr.match(/\/Info (\d+) (\d+) R/);
  const o = s.match(new RegExp('^' + num + ' ' + gen + ' obj\\s*(<<[\\s\\S]*?>>)\\s*endobj', 'm'));
  if (!o) throw new Error('PDF Info object not found');
  let dict = o[1].replace(/\/Author \((?:\\.|[^\\)])*\)/, '');
  dict = dict.slice(0, -2) + '\n/Author (' + name.replace(/([\\()])/g, '\\$1') + ')>>';
  const objOff = buf.length + 1;
  const obj = `\n${num} ${gen} obj\n${dict}\nendobj\n`;
  const xrefOff = buf.length + obj.length;
  const upd = obj + `xref\n0 1\n0000000000 65535 f \n${num} 1\n${String(objOff).padStart(10, '0')} ${gen.padStart(5, '0')} n \n` +
    `trailer\n<</Size ${size} /Root ${root} /Info ${num} ${gen} R /Prev ${prev}>>\nstartxref\n${xrefOff}\n%%EOF\n`;
  fs.appendFileSync(file, Buffer.from(upd, 'latin1'));
}

(async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage();
  await page.goto('file://' + path.resolve(html), { waitUntil: 'load' });
  await page.pdf({
    path: pdf,
    format: 'Letter',
    printBackground: true,
    displayHeaderFooter: true,
    headerTemplate: '<span></span>',
    footerTemplate:
      '<div style="font-family:\'Liberation Serif\',serif;font-size:8pt;color:#555;' +
      'width:100%;margin:0 1in;display:flex;justify-content:space-between">' +
      '<span>' + esc(footer || '') + '</span>' +
      '<span><span class="pageNumber"></span> / <span class="totalPages"></span></span></div>',
    margin: { top: '0.9in', bottom: '0.9in', left: '1in', right: '1in' },
  });
  await browser.close();
  if (author) setAuthor(pdf, author);
})();
