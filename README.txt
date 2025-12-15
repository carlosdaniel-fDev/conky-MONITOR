BKP CONKY HUD - DANIEL
======================================

SISTEMA:
- Distro : Pop!_OS
- Desktop: GNOME
- Kernel : Linux
- Arquitetura: x86_64

HARDWARE DESTINADO:
- CPU : AMD Ryzen 5 5600
- GPU : NVIDIA GeForce RTX 3060
- Driver NVIDIA : Proprietário (nvidia-smi)
- Monitoramento de energia via:
  - CPU: RAPL (intel-rapl compatível com AMD)
  - GPU: nvidia-smi

FUNCIONALIDADE:
- HUD estilo Hacker (AntiX-like)
- Monitoramento:
  - CPU (uso + Watts)
  - GPU (uso, VRAM, temperatura, Watts)
  - Total de consumo (CPU + GPU)
- Inicialização automática com o sistema
- Sem uso de sudo no Conky

ARQUIVOS INCLUSOS:
- conky.conf
- watts_root.sh
- watts.service
- watts.timer

OBSERVAÇÃO IMPORTANTE:
Este HUD utiliza um script ROOT para coletar
o consumo de energia da CPU, pois o Pop!_OS
bloqueia acesso RAPL para usuários comuns.
O Conky apenas lê arquivos temporários em /tmp.

INSTALAÇÃO / RESTAURAÇÃO:
1) Copiar pasta conky para:
   ~/.config/

2) Copiar watts_root.sh para:
   /usr/local/bin/

3) Copiar arquivos:
   watts.service
   watts.timer
   para:
   /etc/systemd/system/

4) Executar:
   systemctl daemon-reload
   systemctl enable --now watts.timer

5) Iniciar o Conky:
   conky -c ~/.config/conky/conky.conf

COMPATIBILIDADE:
✔ AMD Ryzen (Zen)
✔ NVIDIA RTX
✔ Pop!_OS / Ubuntu-based
✖ Não testado em AMD GPU
✖ Não testado em Wayland puro

AUTOR:
Daniel

