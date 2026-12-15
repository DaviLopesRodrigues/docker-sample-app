# O FROM define uma imagem (puxada do Docker Hub) base para construir a minha imagem.
FROM node:lts-alpine
# O WORKDIR define (caso não exista, é criada) a pasta de trabalho dentro da imagem
WORKDIR /app
# A instrução é para criar um grupo e usuário para que as instruções dentro da imagem sejam executadas no user(é uma boa prática)
RUN addgroup dev && adduser -S -G davilopes dev
# O USER fala para utilizar o usuário criado acima (meu)
USER davilopes
# O COPY serve para copiar arquivos do diretório local para a imagem.
# Os pontos (. .) indicam copiar todos arquivos do diretório (primeiro ponto) para o diretório definido no WORKDIR (segundo ponto)
COPY . .
# O RUN executa comandos durante o build da imagem (ex: instala dependências)
RUN apk add --no-cache python3 g++ make
RUN RUN npm install -g yarn
RUN yarn install --production
# O ENV serve para definir uma variável de ambiente (formato NOME=valor)
ENV NODE_ENV=production
# O EXPOSE documenta a porta que a aplicação vai utilizar dentro do container
EXPOSE 3000
# O CMD define um comando executado no momento do run (container é iniciado)
CMD ["node", "src/index.js"]