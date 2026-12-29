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
- Teleporte-se para a malhação ou a loja da sua área usando os pontos locais encontrados no jogo.
- O painel reúne o Auto 2x e a janela do Auto Farm original.
- Minimize a janela e use o botão flutuante com o logotipo Venoy para reabri-la; quando o ambiente não suporta imagens locais, o botão mostra a letra **V**.
- Arraste a janela pela barra superior para mudar sua posição.
- O Auto 2x continua ativo enquanto a janela estiver minimizada, se estiver ligado.
- O script também carrega o [script original de 2cep](https://github.com/2cep/rndm-shit/blob/main/TameACatBoy.txt) em paralelo.

[Ver o código do script](Tame-a-Cat-Boy.lua)

## Como usar

Dentro da experiência **Tame a Cat Boy**, execute o código abaixo em um ambiente compatível com `loadstring`, `game:HttpGet` e simulação de cliques:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/paulovenoy/venoyRobloxScripts/main/Tame-a-Cat-Boy.lua"))()
```

A interface abre com o Auto 2x ligado. Clique no botão de estado para pausá-lo; use **—** para minimizar e **VENOY HUB** para abrir a janela novamente.

A integração do Auto Farm depende do acesso à interface original em `CoreGui`. O logotipo flutuante usa `writefile` e `getcustomasset` (ou `getsynasset`), quando disponíveis. O funcionamento depende dos recursos disponíveis no ambiente e da interface atual do jogo. O script original é obtido de uma fonte externa e seu código está ofuscado.

## Sobre

Projeto de [Paulo Venoy](https://github.com/paulovenoy), fundador do [Venoy Studio](https://venoystudio.online/), de Niterói, RJ. O estúdio cria ferramentas e projetos digitais que transformam tarefas em experiências mais práticas.

**Créditos:** [@venoystudio](https://github.com/Venoy-Studio) · [@paulovenoy](https://github.com/paulovenoy)

[Venoy Studio](https://venoystudio.online/) · [Instagram](https://instagram.com/paulovenoy) · [E-mail](mailto:eupaulovenoy@gmail.com)
