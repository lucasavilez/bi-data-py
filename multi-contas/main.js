const { app, BaseWindow, BrowserWindow, WebContentsView, ipcMain } = require('electron');
const fs = require('fs');
const path = require('path');

const TOOLBAR_H = 56;
const cfgPath = ['accounts.json', 'accounts.example.json']
  .map((f) => path.join(__dirname, f))
  .find((p) => fs.existsSync(p));
const config = JSON.parse(fs.readFileSync(cfgPath, 'utf8'));
const URL = config.url || 'https://valoridle.com.br';

let win, toolbar;
let views = [];
let mode = 'grid'; // grid | side | single
let current = 0;

// Preenche e envia o formulário de login (melhor esforço, funciona com campos padrão).
const autoLoginScript = (email, password) => `
(() => {
  const pass = document.querySelector('input[type=password]');
  if (!pass) return 'sem-form';
  const user = document.querySelector('input[type=email], input[name*=mail i], input[name*=user i], input[type=text]');
  const set = (el, v) => {
    const setter = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set;
    setter.call(el, v);
    el.dispatchEvent(new Event('input', { bubbles: true }));
    el.dispatchEvent(new Event('change', { bubbles: true }));
  };
  if (user) set(user, ${JSON.stringify(email)});
  set(pass, ${JSON.stringify(password)});
  const form = pass.closest('form');
  const btn = (form || document).querySelector('button[type=submit], input[type=submit]') ||
    [...(form || document).querySelectorAll('button')].find((b) => /entrar|login|acessar/i.test(b.textContent));
  setTimeout(() => (btn ? btn.click() : form && form.requestSubmit()), 300);
  return 'enviado';
})()`;

function createViews() {
  views = config.accounts.map((acc, i) => {
    const view = new WebContentsView({
      webPreferences: { partition: `persist:conta${i + 1}` }, // sessão isolada e salva
    });
    const wc = view.webContents;
    wc.setWindowOpenHandler(({ url }) => { wc.loadURL(url); return { action: 'deny' }; });
    let attempts = 0;
    const tryLogin = async () => {
      if (!acc.email || !acc.password || attempts >= 3) return;
      try {
        const r = await wc.executeJavaScript(autoLoginScript(acc.email, acc.password));
        if (r === 'enviado') attempts++;
      } catch {}
    };
    wc.on('did-finish-load', () => setTimeout(tryLogin, 800));
    wc.on('did-navigate-in-page', () => setTimeout(tryLogin, 800));
    view.resetAttempts = () => { attempts = 0; };
    wc.loadURL(URL);
    win.contentView.addChildView(view);
    return view;
  });
}

function layout() {
  const [w, h] = win.getContentSize();
  const areaH = h - TOOLBAR_H;
  toolbar.setBounds({ x: 0, y: 0, width: w, height: TOOLBAR_H });
  const n = views.length;
  views.forEach((v, i) => {
    let b = null;
    if (mode === 'single') {
      if (i === current) b = { x: 0, y: TOOLBAR_H, width: w, height: areaH };
    } else if (mode === 'side') {
      const cw = Math.floor(w / n);
      b = { x: i * cw, y: TOOLBAR_H, width: cw, height: areaH };
    } else {
      const cols = 2, rows = Math.ceil(n / cols);
      const cw = Math.floor(w / cols), ch = Math.floor(areaH / rows);
      b = { x: (i % cols) * cw, y: TOOLBAR_H + Math.floor(i / cols) * ch, width: cw, height: ch };
    }
    v.setVisible(!!b);
    if (b) v.setBounds(b);
  });
  toolbar.webContents.send('state', { mode, current, names: config.accounts.map((a, i) => a.name || `Conta ${i + 1}`) });
}

app.whenReady().then(() => {
  win = new BaseWindow({ width: 1600, height: 900, title: 'Multi Contas', backgroundColor: '#14141c' });
  toolbar = new WebContentsView({
    webPreferences: { preload: path.join(__dirname, 'preload.js') },
  });
  win.contentView.addChildView(toolbar);
  toolbar.webContents.loadFile(path.join(__dirname, 'toolbar.html'));
  createViews();
  toolbar.webContents.once('did-finish-load', layout);
  win.on('resize', layout);

  ipcMain.on('mode', (_, m) => { mode = m; layout(); });
  ipcMain.on('select', (_, i) => { current = i; mode = 'single'; layout(); });
  ipcMain.on('reload', () => views.forEach((v) => { v.resetAttempts(); v.webContents.loadURL(URL); }));
  win.on('closed', () => app.quit());
});
app.on('window-all-closed', () => app.quit());
