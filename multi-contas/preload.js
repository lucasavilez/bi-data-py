const { contextBridge, ipcRenderer } = require('electron');
contextBridge.exposeInMainWorld('api', {
  mode: (m) => ipcRenderer.send('mode', m),
  select: (i) => ipcRenderer.send('select', i),
  reload: () => ipcRenderer.send('reload'),
  onState: (cb) => ipcRenderer.on('state', (_, s) => cb(s)),
});
