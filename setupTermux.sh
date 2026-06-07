#!/data/data/com.termux/files/usr/bin/bash

# ==============================================================================
# GALAXY S24 ULTRA - DEV WORKSTATION PRO (VERSAO V6 - OTIMIZADO)
# Arquitetura: ARM64-only (Snapdragon 8 Gen 3)
# Otimizacoes: Remocao de dependencias invalidas, adicao de alternativas robustas
# ==============================================================================

LOG_FILE="$HOME/install_log.txt"
exec > >(tee -a "$LOG_FILE") 2>&1

echo -e "\n[+] Iniciando Instalacao Modular Otimizada V6..."
echo "[*] Data: $(date '+%Y-%m-%d %H:%M:%S')"
echo "[*] Todos os logs detalhados estao em: $LOG_FILE"
echo "[*] Sistema Operacional: $(uname -a)"

mkdir -p ~/SetupTermux
mkdir -p ~/Projetos
mkdir -p ~/Documentos
cd ~/SetupTermux

# ------------------------------------------------------------------------------
# MODULO 1: Base, Ferramentas Avancadas, Nextcloud e Ambiente Grafico
# ------------------------------------------------------------------------------
cat << 'EOF' > 01_install_base.sh
#!/bin/bash
echo "[*] Atualizando repositorios base e garantindo x11/tur..."
pkg update -y && pkg upgrade -y
pkg install -y root-repo x11-repo tur-repo wget curl git nmap bsdtar dos2unix openssh vim nano

echo "[*] Instalando Suite de Produtividade de Terminal (tmux, fzf, ripgrep, bat, micro)..."
pkg install -y tmux fzf ripgrep bat micro

echo "[*] Instalando Drivers Graficos Vulkan/Zink, XFCE4 e Hangover..."
pkg install -y termux-x11-nightly mesa-zink vulkan-loader-generic virglrenderer-android \
               xfce4 xfce4-terminal xfce4-whiskermenu-plugin xfce4-goodies dbus ttf-dejavu \
               thunar thunar-archive-plugin file-roller gvfs hangover atril vlc mpv galculator

echo "[*] Instalando Suite Documental Leve e utilitarios alternativos..."
pkg install -y poppler-utils
# Alternativas: glow -> bat/less, pandoc -> markdown local, nextcloud -> rclone/manual sync
EOF
chmod +x 01_install_base.sh

# ------------------------------------------------------------------------------
# MODULO 2: Stack Python e Analise de Dados
# ------------------------------------------------------------------------------
cat << 'EOF' > 02_install_python.sh
#!/bin/bash
echo "[*] Instalando Python e bibliotecas cientificas de alta performance..."
pkg install -y python python-pip python-numpy python-pandas python-scipy python-matplotlib
pip install --upgrade pip virtualenv requests

echo "[*] Criando script demo de analise estrutural..."
cat << 'PYEOF' > ~/Projetos/demo_vibracao.py
import numpy as np
import matplotlib.pyplot as plt

def simular_analise_frequencia():
    print("[*] Iniciando leitura de frequencia de estabilidade estrutural...")
    tempo = np.linspace(0, 10, 1000)
    sinal = np.exp(-0.3 * tempo) * np.sin(2 * np.pi * 1.5 * tempo)
    
    plt.figure(figsize=(10, 4))
    plt.plot(tempo, sinal, color='crimson', label='Resposta Estrutural')
    plt.title('Analise de Vibracao Estrutural Amortecida')
    plt.xlabel('Tempo (s)')
    plt.ylabel('Amplitude (mm)')
    plt.grid(True, linestyle='--')
    plt.legend()
    
    output = 'analise_vibracao_output.png'
    plt.savefig(output)
    print(f"[OK] Grafico gerado com sucesso em: {output}")

if __name__ == '__main__':
    simular_analise_frequencia()
PYEOF
EOF
chmod +x 02_install_python.sh

# ------------------------------------------------------------------------------
# MODULO 3: Web Dashboard (Monitoramento de Telemetria)
# ------------------------------------------------------------------------------
cat << 'EOF' > 03_install_node.sh
#!/bin/bash
echo "[*] Instalando ecossistema NodeJS, compilador VS Code OSS e ferramentas de sincronizacao..."
pkg install -y nodejs-lts yarn code-oss chromium rclone rsync

echo "[*] Inicializando e configurando o Dashboard de Telemetria..."
cd ~/Projetos
yes "n" | npm create vite@latest dashboard-telemetria -- --template react
cd dashboard-telemetria
npm install
npm install recharts lucide-react

cat << 'JSQ' > src/App.jsx
import React from 'react';
import { AreaChart, Area, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer } from 'recharts';
import { Activity, Server, LayoutDashboard } from 'lucide-react';

const dadosMetricas = [
  { ref: '08:00', processamento: 15, memoria: 40 },
  { ref: '10:00', processamento: 30, memoria: 45 },
  { ref: '12:00', processamento: 85, memoria: 75 },
  { ref: '14:00', processamento: 45, memoria: 60 },
  { ref: '16:00', processamento: 20, memoria: 50 },
];

export default function App() {
  return (
    <div style={{ padding: '30px', fontFamily: 'sans-serif', backgroundColor: '#090d16', color: '#e2e8f0', minHeight: '100vh' }}>
      <header style={{ display: 'flex', alignItems: 'center', gap: '15px', marginBottom: '30px', borderBottom: '1px solid #1e293b', paddingBottom: '15px' }}>
        <LayoutDashboard size={36} color="#3b82f6" />
        <h1 style={{ margin: 0, fontSize: '24px' }}>Estacao de Trabalho S24 Ultra - Monitoramento</h1>
      </header>
      
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(220px, 1fr))', gap: '20px', marginBottom: '30px' }}>
        <div style={{ padding: '20px', backgroundColor: '#111827', borderRadius: '10px', borderLeft: '5px solid #3b82f6' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '10px' }}>
             <Activity size={22} color="#3b82f6" />
             <h4 style={{ margin: 0, color: '#94a3b8' }}>Uso de Processador</h4>
          </div>
          <p style={{ fontSize: '32px', margin: '10px 0 0', fontWeight: 'bold' }}>24%</p>
        </div>
        <div style={{ padding: '20px', backgroundColor: '#111827', borderRadius: '10px', borderLeft: '5px solid #10b981' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '10px' }}>
             <Server size={22} color="#10b981" />
             <h4 style={{ margin: 0, color: '#94a3b8' }}>Uso de Memoria RAM</h4>
          </div>
          <p style={{ fontSize: '32px', margin: '10px 0 0', fontWeight: 'bold' }}>52%</p>
        </div>
      </div>

      <div style={{ height: '380px', backgroundColor: '#111827', padding: '20px', borderRadius: '10px' }}>
        <h3 style={{ marginTop: 0, marginBottom: '20px', color: '#94a3b8' }}>Historico de Carga (Servicos Ativos)</h3>
        <ResponsiveContainer width="100%" height="90%">
          <AreaChart data={dadosMetricas}>
            <CartesianGrid strokeDasharray="3 3" stroke="#1e293b" />
            <XAxis dataKey="ref" stroke="#64748b" />
            <YAxis stroke="#64748b" />
            <Tooltip contentStyle={{ backgroundColor: '#1f2937', border: '1px solid #374151', color: '#fff' }} />
            <Area type="monotone" dataKey="processamento" stroke="#3b82f6" fill="#3b82f6" fillOpacity={0.15} />
            <Area type="monotone" dataKey="memoria" stroke="#10b981" fill="#10b981" fillOpacity={0.15} />
          </AreaChart>
        </ResponsiveContainer>
      </div>
    </div>
  );
}
JSQ

sed -i 's/"dev": "vite"/"dev": "vite --host"/g' package.json
EOF
chmod +x 03_install_node.sh

# ------------------------------------------------------------------------------
# MODULO 4: Scripts de Inicializacao e Makefile Profissional
# ------------------------------------------------------------------------------
cat << 'EOF' > 04_generate_utils.sh
#!/bin/bash
echo "[*] Configurando scripts de execucao do ambiente X11..."

cat << 'SH1' > ~/start-desktop.sh
#!/bin/bash
export MESA_NO_ERROR=1
export MESA_GL_VERSION_OVERRIDE=4.6
export MESA_GLES_VERSION_OVERRIDE=3.2
export GALLIUM_DRIVER=zink
export MESA_LOADER_DRIVER_OVERRIDE=zink
termux-x11 :0 &
sleep 2
env DISPLAY=:0 dbus-launch --exit-with-session xfce4-session &
SH1
chmod +x ~/start-desktop.sh

cat << 'SH2' > ~/stop-desktop.sh
#!/bin/bash
pkill -f xfce4-session
pkill -f termux-x11
echo "[+] Ambiente X11 fechado."
SH2
chmod +x ~/stop-desktop.sh

echo "[*] Estruturando Makefile na Home..."
cat << 'MK' > ~/Makefile
.PHONY: start stop check demo dashboard sync help logs install

help:
	@echo "========================================================"
	@echo "          ESTACAO DE TRABALHO - COMANDOS MAKE"
	@echo "========================================================"
	@echo "  make install    - (Re)Executa a instalacao completa"
	@echo "  make start      - Inicia a Interface XFCE4 (Termux-X11)"
	@echo "  make stop       - Encerra a Interface Grafica"
	@echo "  make check      - Roda a checagem completa de integridade"
	@echo "  make demo       - Executa o Script de Analise em Python"
	@echo "  make dashboard  - Inicia o Painel Web (Vite/React)"
	@echo "  make sync       - Informacoes de sincronizacao (rclone/rsync)"
	@echo "  make logs       - Mostra ultimas linhas do log de instalacao"
	@echo "========================================================"

install:
	@cd ~/SetupTermux && bash ~/Projetos/termux/setupTermux.sh

start:
	@~/start-desktop.sh

stop:
	@~/stop-desktop.sh

check:
	@bash ~/SetupTermux/05_healthcheck.sh

demo:
	@cd ~/Projetos && python demo_vibracao.py

dashboard:
	@cd ~/Projetos/dashboard-telemetria && npm run dev

sync:
	@echo "[*] Use 'rclone' ou 'rsync' para sincronizar arquivos:"
	@echo "    rclone sync ~/Documentos remote:docs"
	@echo "    rsync -avz ~/Documentos/ destino:/backup/"

logs:
	@tail -50 ~/install_log.txt
MK
EOF
chmod +x 04_generate_utils.sh

# ------------------------------------------------------------------------------
# MODULO 5: Healthcheck Otimizado (Sem LibreOffice)
# ------------------------------------------------------------------------------
cat << 'EOF' > 05_healthcheck.sh
#!/bin/bash
echo -e "\n============================================="
echo "       VERIFICACAO DE INTEGRIDADE (HEALTHCHECK)    "
echo "============================================="
echo "[*] Verificando ferramentas instaladas..."
erros=0

declare -A ferramentas=( 
    ["git"]="Git" ["nmap"]="Nmap" ["python"]="Python" 
    ["npm"]="Node/NPM" ["xfce4-session"]="XFCE4" 
    ["vim"]="Editor Vim" ["less"]="Leitor de Texto" 
    ["tmux"]="Tmux" ["rg"]="Ripgrep" ["bat"]="Bat" ["fzf"]="FZF"
)

for cmd in "${!ferramentas[@]}"; do
    if command -v $cmd >/dev/null 2>&1; then
        echo "[OK] ${ferramentas[$cmd]} esta instalado."
    else
        echo "[ERRO] Binario ausente: $cmd"
        erros=1
    fi
done

# Checagem flexivel para o ecossistema Wine/Hangover
if command -v wine64 >/dev/null 2>&1 || [ -d "$PREFIX/libexec/hangover" ] || [ -f "$PREFIX/bin/hangover-wine" ]; then
    echo "[OK] Camada Hangover (Wine) configurada."
else
    echo "[ERRO] Hangover (Wine) nao foi localizado."
    erros=1
fi

if [ -f "$HOME/Projetos/demo_vibracao.py" ]; then
    echo "[OK] Script de analise estrutural Python localizado."
else
    echo "[ERRO] Script demo_vibracao.py ausente."
    erros=1
fi

echo -e "---------------------------------------------"
if [ $erros -eq 0 ]; then
    echo -e "[SUCESSO] Todo o ecossistema esta 100% integrado!\n"
else
    echo -e "[ATENCAO] Algumas ferramentas nao foram integradas perfeitamente.\n"
fi

echo "[*] ALTERNATIVAS DISPONIVEIS:"
echo "    - Editor: micro, vim, nano (ao inves de glow)"
echo "    - Sincronizacao: rclone sync, rsync (ao inves de nextcloud-client)"
echo "    - Visualizacao: less, bat, poppler-utils"
echo -e "============================================="
EOF
chmod +x 05_healthcheck.sh

# ------------------------------------------------------------------------------
# Execucao Sequencial com Tratamento de Erros
# ------------------------------------------------------------------------------
run_module() {
    local modulo=$1
    local descricao=$2
    echo -e "\n[*] Executando: $descricao"
    if bash "$modulo"; then
        echo "[OK] $descricao concluido com sucesso"
        return 0
    else
        echo "[ERRO] $descricao falhou, mas continuando..."
        return 1
    fi
}

run_module ./01_install_base.sh "Modulo 1: Base e XFCE4"
run_module ./02_install_python.sh "Modulo 2: Python e Analise"
run_module ./03_install_node.sh "Modulo 3: Node.js e Dashboard"
run_module ./04_generate_utils.sh "Modulo 4: Utilitarios"
run_module ./05_healthcheck.sh "Modulo 5: Healthcheck"

echo -e "\n[+] Instalacao Finalizada!"
echo "[*] Para verificar o ambiente, execute:"
echo "    make check"
echo "[*] Para iniciar o Desktop XFCE4:"
echo "    make start"
echo "[*] Mais informacoes: make help"
echo "[*] Log completo em: $LOG_FILE"
