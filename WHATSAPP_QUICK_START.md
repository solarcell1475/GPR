# WhatsApp 快速啟動指南

## 🚀 三步激活 Moltbot WhatsApp

### 步驟 1: 安裝 Moltbot CLI

```bash
npm install -g @moltbot/cli
# 或
npm install -g openclaw
```

### 步驟 2: 配置 WhatsApp 號碼

編輯 `~/moltbot-titan-ai/moltbot/config/channels.json`:

```json
{
  "whatsapp": {
    "enabled": true,
    "allowlist": ["+852YOUR_NUMBER"],  // 替換為您的號碼
    "defaultLanguage": "zh-hk"
  }
}
```

### 步驟 3: 登錄並啟動

**方法 A: 使用自動化腳本（推薦）**
```bash
cd ~/moltbot-titan-ai
./scripts/whatsapp_login.sh
```

**方法 B: 手動登錄**
```bash
cd ~/moltbot-titan-ai
moltbot login whatsapp --config moltbot/config
# 掃描 QR 碼
moltbot start --config moltbot/config
```

---

## 📱 登錄流程

1. 執行登錄命令
2. 終端顯示 QR 碼
3. 手機 WhatsApp → 設定 → 已連結的裝置 → 連結裝置
4. 掃描 QR 碼
5. 等待連接成功

---

## ✅ 驗證

發送測試訊息到您的 WhatsApp 號碼：
- 文字: 「你好」
- 語音: 錄製「幫我寫個計數器」

檢查日誌：
```bash
tail -f ~/moltbot-titan-ai/logs/moltbot.log
```

---

## 🔧 常用命令

```bash
# 啟動所有服務
cd ~/moltbot-titan-ai && ./scripts/start_all.sh

# 監控系統
./scripts/monitor.sh

# 查看日誌
./scripts/logs.sh all

# 停止服務
./scripts/stop_all.sh
```

---

## 📖 完整文檔

詳細設置指南: `~/moltbot-titan-ai/WHATSAPP_SETUP.md`
