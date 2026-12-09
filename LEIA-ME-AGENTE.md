# Tarefa: fotos "Antes" ao lado do vídeo "Depois" (site Airbnb do Guilherme)

Repositório: `guironasrn2k14-pixel/AIRBNB` (arquivo `index.html` na raiz).

## Regra principal
**Não faça commit, push nem deploy sem a autorização do Guilherme.** Faça tudo localmente, mostre o resultado (print ou link local) e espere ele aprovar.

## Passo a passo
1. Copie para a **raiz do repositório** (junto do `index.html`) as 4 fotos deste pacote:
   `foto-antes01.jpg`, `foto-antes02.jpg`, `foto-antes03.jpg`, `foto-bath01.jpg`.
   Não apague as fotos antigas (`foto-antes01.jpg.jpeg` etc.) até o Guilherme aprovar.
2. No `index.html`, aplique as 3 alterações descritas em `alteracao-fotos-antes.txt`, nesta ordem:
   - Passo 1: trocar o bloco `pares: [ ... ]` dentro de `const CONFIG`.
   - Passo 2: colar o CSS antes de `</style>` (só se a regra `.nofoto` ainda não existir).
   - Passo 3: substituir a função `buildComparatorWidget` inteira (e remover `acharFoto`, se existir).
3. Não mude mais nada: textos, cores, preços, idiomas e tema ficam como estão.
4. Teste com um servidor local (`python3 -m http.server`) no desktop e em tela de celular:
   - as fotos do quarto devem alternar a cada 2,5 s na metade direita;
   - o vídeo do YouTube (`mb7jfXv49M4`) roda na metade esquerda;
   - arrastar a régua e os botões "Ver Fotos (Antes)" / "Ver Vídeo (Depois)" funcionam;
   - não aparece nenhum cartão "Foto não encontrada".
5. Mostre ao Guilherme o resultado e só publique se ele autorizar.
