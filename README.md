# Mermaid ER Viewer

輸入 Mermaid `erDiagram` 語法，即時看到資料表關係圖。支援縮放、拖曳、拖檔開啟、匯出 SVG。
mermaid 已打包進 image，執行時不需連外網。

## 啟動

```bash
docker compose up -d --build
```

開 `http://<server-ip>:8080`

## 離線 server

```bash
docker build -t mermaid-viewer .
docker save mermaid-viewer -o mermaid-viewer.tar
# 帶到 server 後
docker load -i mermaid-viewer.tar
docker run -d -p 8080:80 --restart unless-stopped mermaid-viewer
```
