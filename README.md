<div align="center">

# venoyRobloxScripts

Scripts para Roblox com interfaces práticas, feitos para deixar as experiências mais fáceis de usar.

[Scripts](#scripts) · [Como usar](#como-usar) · [Sobre](#sobre)

**Roblox** · **Luau** · **Venoy Studio**

</div>

## Scripts

### Tame a Cat Boy — Domestique seu Menino Gato

Uma interface azul para controlar o Auto 2x, que tenta clicar nos pontos roxos de bônus quando aparecem na tela.

- Ligue ou desligue o Auto 2x pela interface.
- Navegue por abas para acessar recursos, movimento, códigos e a área social.
- Use Fly com controles para subir e descer, pulo infinito e Speed com velocidade 32.
- Solicite emotes de acenar e dançar ou escreva uma mensagem para enviar ao chat geral ao clicar no botão. A disponibilidade e a visibilidade dependem do jogo e do servidor.
- Experimente invisibilidade e tamanho gigante locais, quando o avatar permitir.
- Copie os códigos `C4TB0Y` e `POWER2XD` para testar no jogo; a validade não foi confirmada.
- Teleporte-se para a malhação ou a loja da sua área usando os pontos locais encontrados no jogo.
- O painel reúne o Auto 2x e a janela do Auto Farm original.
- Minimize a janela e use o botão flutuante com o logotipo Venoy para reabri-la; quando o ambiente não suporta imagens locais, o botão mostra a letra **V**.
- Arraste a janela pela barra superior para mudar sua posição.
- O Auto 2x continua ativo enquanto a janela estiver minimizada, se estiver ligado.
- O script também carrega o [script original de 2cep](https://github.com/2cep/rndm-shit/blob/main/TameACatBoy.txt) em paralelo.

[Ver o código do script](Tame-a-Cat-Boy.lua)

### Tower of Hell

[Tower-of-Hell.lua](Tower-of-Hell.lua) traz teleporte ao ponto final, tentativa automática ao encontrar um novo final, Fly, pulo infinito, velocidade ajustável, Fullbright e opções para salvar e retornar à posição. O teleporte usa caminhos públicos como referência: [retpirato/Roblox-Scripts](https://github.com/retpirato/Roblox-Scripts/blob/master/Tower%20Of%20Hell.lua). A estrutura da torre e as validações do jogo podem mudar; chegar ao ponto final não garante a vitória.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/paulovenoy/venoyRobloxScripts/main/Tower-of-Hell.lua"))()
```

## Como usar

Dentro da experiência **Tame a Cat Boy**, execute o código abaixo em um ambiente compatível com `loadstring`, `game:HttpGet` e simulação de cliques:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/paulovenoy/venoyRobloxScripts/main/Tame-a-Cat-Boy.lua"))()
```

A interface rolável abre com o Auto 2x ligado. No Fly, use os botões para subir ou descer; no teclado, use Espaço e Ctrl esquerdo. Os efeitos de invisibilidade e tamanho são alterações locais, e o servidor pode rejeitar alterações de movimento. Clique no botão de estado para pausá-lo; use **—** para minimizar e **VENOY HUB** para abrir a janela novamente.

A integração do Auto Farm depende do acesso à interface original em `CoreGui`. O logotipo flutuante usa `writefile` e `getcustomasset` (ou `getsynasset`), quando disponíveis. O funcionamento depende dos recursos disponíveis no ambiente e da interface atual do jogo. O script original é obtido de uma fonte externa e seu código está ofuscado.

## Sobre

Projeto de [Paulo Venoy](https://github.com/paulovenoy), fundador do [Venoy Studio](https://venoystudio.online/), de Niterói, RJ. O estúdio cria ferramentas e projetos digitais que transformam tarefas em experiências mais práticas.

**Créditos:** [@venoystudio](https://github.com/Venoy-Studio) · [@paulovenoy](https://github.com/paulovenoy)

[Venoy Studio](https://venoystudio.online/) · [Instagram](https://instagram.com/paulovenoy) · [E-mail](mailto:eupaulovenoy@gmail.com)
