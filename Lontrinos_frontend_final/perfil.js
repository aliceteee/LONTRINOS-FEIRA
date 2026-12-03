(() => {
  const API = "http://localhost:3000";
  const token = localStorage.getItem("tokenLontrinos");

  let usuario;

  try {
    usuario = JSON.parse(localStorage.getItem("usuarioLogado") || "null");
  } catch { }

  if (!usuario || !token) {
    location.replace("login.html");
    return;
  }

  const $ = id => document.getElementById(id);

  let estante = [];
  let filtroAtual = "todos";
  let pronta = false;
  let salvando = false;
  let fotoNova;

  const statusLivros = {
    lidos: "Lido",
    lendo: "Lendo",
    quero: "Quero ler"
  };

  function limparSessao() {
    localStorage.removeItem("usuarioLogado");
    localStorage.removeItem("tokenLontrinos");
  }

  async function requisicao(caminho, opcoes = {}) {
    const resposta = await fetch(`${API}${caminho}`, {
      ...opcoes,
      headers: {
        Authorization: `Bearer ${token}`,
        "Content-Type": "application/json",
        ...(opcoes.headers || {})
      }
    });

    const dados = await resposta.json().catch(() => ({}));

    if (!resposta.ok) {
      throw new Error(
        dados.erro ||
        dados.message ||
        "Não foi possível completar a operação."
      );
    }

    return dados;
  }

  function elemento(tag, texto, classe) {
    const el = document.createElement(tag);

    if (texto !== undefined) {
      el.textContent = texto;
    }

    if (classe) {
      el.className = classe;
    }

    return el;
  }

  function botao(texto, acao, classe) {
    const b = elemento("button", texto, classe);

    b.type = "button";
    b.addEventListener("click", acao);

    return b;
  }

  function aviso(texto) {
    $("avisoEstante").textContent = texto;
  }

  function diasRestantes(data, dias) {
    return Math.max(
      0,
      Math.ceil(
        (
          new Date(data).getTime() +
          dias * 86400000 -
          Date.now()
        ) / 86400000
      )
    );
  }

  function imagem(u) {
    return u.foto || "assets/user.jpg";
  }

  function preencher(u) {
    $("perfil-nome").textContent = u.nome || "Leitor";

    $("perfil-usuario").textContent = u.apelido
      ? `@${u.apelido}`
      : "Escolha seu @usuário para conversar";

    $("perfil-email").textContent = u.email || "—";

    $("perfil-livro-favorito").textContent =
      u.livroFavorito || "Ainda não escolhido";

    $("perfil-lendo").textContent =
      u.lendoAtualmente || "Ainda não informado";

    $("perfil-bio").textContent =
      u.bio || "Conte um pouquinho sobre você e suas leituras...";

    let generos = [];

    try {
      generos = Array.isArray(u.generosFavoritos)
        ? u.generosFavoritos
        : JSON.parse(u.generosFavoritos || "[]");
    } catch { }

    if (!Array.isArray(generos)) {
      generos = [];
    }

    $("perfil-generos").textContent = generos.length
      ? generos.join(" · ")
      : "Escolha seus favoritos";

    $("perfil-bio-input").value = u.bio || "";
    $("perfil-livro-input").value = u.livroFavorito || "";
    $("perfil-lendo-input").value = u.lendoAtualmente || "";

    Array.from($("perfil-generos-input").options).forEach(op => {
      op.selected = generos.includes(op.value);
    });

    $("perfil-assinante").textContent = u.assinante
      ? "✦ Assinante Lontrinos"
      : "✦ Leitor Lontrinos";

    $("perfil-avatar").src = imagem(u);
    $("perfil-avatar-editar").src = imagem(u);

    $("perfil-nome-input").value = u.nome || "";
    $("perfil-apelido").value = u.apelido || "";

    const nomeDias = u.nomeAlteradoEm
      ? diasRestantes(u.nomeAlteradoEm, 7)
      : 0;

    const apelidoDias = u.apelidoAlteradoEm
      ? diasRestantes(u.apelidoAlteradoEm, 30)
      : 0;

    $("perfil-nome-input").readOnly = nomeDias > 0;
    $("perfil-apelido").readOnly = apelidoDias > 0;

    $("avisoNome").textContent = nomeDias
      ? `Você poderá mudar seu nome em ${nomeDias} dia(s).`
      : "Pode ser alterado a cada 7 dias.";

    $("avisoApelido").textContent = apelidoDias
      ? `Você poderá mudar seu @usuário em ${apelidoDias} dia(s).`
      : "Obrigatório para usar o chat. Alteração a cada 30 dias.";

    if (!u.apelido) {
      $("secaoEditar").hidden = false;

      $("perfil-retorno").textContent =
        "Escolha um nome de usuário para participar dos chats.";
    }
  }

  function atualizarUsuario(u) {
    usuario = u;

    localStorage.setItem(
      "usuarioLogado",
      JSON.stringify(u)
    );
  }

  function criarCapa(livro) {
    const capa = elemento("div", undefined, "estante-capa");
    const img = elemento("img");

    const capaValida =
      livro.capa &&
      /^https:\/\/(covers\.openlibrary\.org|books\.google\.com|books\.googleusercontent\.com)\//.test(livro.capa);

    img.src = capaValida
      ? livro.capa
      : "assets/logoLontrino.png";

    img.alt = `Capa de ${livro.titulo}`;
    img.loading = "lazy";

    img.addEventListener("error", () => {
      if (!img.src.endsWith("logoLontrino.png")) {
        img.src = "assets/logoLontrino.png";
      }
    });

    capa.append(img);

    return capa;
  }

  async function salvarEstante(nova) {
    if (!pronta || salvando) {
      return false;
    }

    salvando = true;

    try {
      const u = await requisicao("/api/leitores/perfil", {
        method: "PUT",
        body: JSON.stringify({
          estante: nova
        })
      });

      estante = Array.isArray(u.estante)
        ? u.estante
        : nova;

      atualizarUsuario(u);
      renderEstante();

      aviso("Estante atualizada!");

      return true;

    } catch (erro) {
      aviso(erro.message);
      return false;

    } finally {
      salvando = false;
    }
  }

  function alterarStatus(id, status) {
    return salvarEstante(
      estante.map(livro =>
        livro.id === id
          ? { ...livro, status }
          : livro
      )
    );
  }

  function alternarFavorito(id) {
    return salvarEstante(
      estante.map(livro =>
        livro.id === id
          ? { ...livro, favorito: !livro.favorito }
          : livro
      )
    );
  }

  function removerLivro(id) {
    const livro = estante.find(l => l.id === id);

    if (!livro) {
      return;
    }

    if (!confirm(`Deseja remover "${livro.titulo}" da sua estante?`)) {
      return;
    }

    salvarEstante(
      estante.filter(l => l.id !== id)
    );
  }

  function fecharMenus() {
    document.querySelectorAll(".estante-menu").forEach(menu => {
      menu.hidden = true;
    });

    document.querySelectorAll(".estante-menu-botao").forEach(b => {
      b.setAttribute("aria-expanded", "false");
    });
  }

  function criarMenuLivro(livro) {
    const container = elemento(
      "div",
      undefined,
      "estante-menu-container"
    );

    const menu = elemento(
      "div",
      undefined,
      "estante-menu"
    );

    menu.hidden = true;

    const abrirMenu = botao(
      "⋯",
      e => {
        e.stopPropagation();

        const estavaAberto = !menu.hidden;

        fecharMenus();

        menu.hidden = estavaAberto;

        abrirMenu.setAttribute(
          "aria-expanded",
          String(!menu.hidden)
        );
      },
      "estante-menu-botao"
    );

    abrirMenu.title = "Opções do livro";

    abrirMenu.setAttribute(
      "aria-label",
      `Opções de ${livro.titulo}`
    );

    abrirMenu.setAttribute("aria-expanded", "false");

    const opcoes = [
      ["lidos", "Marcar como lido"],
      ["lendo", "Estou lendo"],
      ["quero", "Quero ler"]
    ];

    opcoes.forEach(([status, texto]) => {
      const opcao = botao(
        texto,
        () => {
          fecharMenus();

          if (livro.status !== status) {
            alterarStatus(livro.id, status);
          }
        },
        livro.status === status ? "ativo" : ""
      );

      menu.append(opcao);
    });

    const remover = botao(
      "Remover livro",
      () => {
        fecharMenus();
        removerLivro(livro.id);
      },
      "estante-remover"
    );

    menu.append(remover);
    container.append(abrirMenu, menu);

    return container;
  }

  function criarCardLivro(livro) {
    const card = elemento(
      "article",
      undefined,
      "estante-livro"
    );

    const capa = criarCapa(livro);

    const info = elemento(
      "div",
      undefined,
      "estante-info"
    );

    const tituloLinha = elemento(
      "div",
      undefined,
      "estante-titulo-linha"
    );

    const titulo = elemento("strong", livro.titulo);
    titulo.title = livro.titulo;

    const menu = criarMenuLivro(livro);

    tituloLinha.append(titulo, menu);

    const autor = elemento(
      "p",
      livro.autor || "Autor não informado",
      "estante-autor"
    );

    autor.title = livro.autor || "";

    const acoes = elemento(
      "div",
      undefined,
      "estante-acoes"
    );

    const status = elemento(
      "span",
      statusLivros[livro.status] || "Quero ler",
      "estante-status"
    );

    const coracao = botao(
      livro.favorito ? "♥" : "♡",
      () => alternarFavorito(livro.id),
      livro.favorito
        ? "estante-coracao favoritado"
        : "estante-coracao"
    );

    coracao.title = livro.favorito
      ? "Desfavoritar"
      : "Favoritar";

    coracao.setAttribute(
      "aria-label",
      livro.favorito
        ? "Remover dos favoritos"
        : "Adicionar aos favoritos"
    );

    coracao.setAttribute(
      "aria-pressed",
      String(Boolean(livro.favorito))
    );

    acoes.append(status, coracao);

    info.append(
      tituloLinha,
      autor,
      acoes
    );

    card.append(capa, info);

    return card;
  }

  function criarCardFavorito(livro) {
    const card = elemento(
      "article",
      undefined,
      "estante-livro"
    );

    const capa = criarCapa(livro);

    const info = elemento(
      "div",
      undefined,
      "estante-info"
    );

    const titulo = elemento("strong", livro.titulo);
    titulo.title = livro.titulo;

    const autor = elemento(
      "p",
      livro.autor || "Autor não informado",
      "estante-autor"
    );

    autor.title = livro.autor || "";

    info.append(titulo, autor);
    card.append(capa, info);

    return card;
  }

  function criarCardResultado(livro) {
    const card = elemento(
      "article",
      undefined,
      "estante-livro"
    );

    const capa = criarCapa(livro);

    const info = elemento(
      "div",
      undefined,
      "estante-info"
    );

    const titulo = elemento("strong", livro.titulo);
    titulo.title = livro.titulo;

    const autor = elemento(
      "p",
      livro.autor || "Autor não informado",
      "estante-autor"
    );

    const select = elemento("select");

    select.setAttribute(
      "aria-label",
      "Situação da leitura"
    );

    const opcoes = [
      ["quero", "Quero ler"],
      ["lendo", "Lendo"],
      ["lidos", "Lido"]
    ];

    opcoes.forEach(([valor, texto]) => {
      const opcao = elemento("option", texto);

      opcao.value = valor;
      select.append(opcao);
    });

    const existente = estante.find(l => l.id === livro.id);

    select.value = existente?.status || "quero";
    select.disabled = Boolean(existente);

    const adicionar = botao(
      existente ? "Na sua estante ✓" : "Adicionar",
      async () => {
        if (salvando) {
          return;
        }

        if (estante.some(l => l.id === livro.id)) {
          aviso("Este livro já está na sua estante.");
          return;
        }

        adicionar.disabled = true;

        const sucesso = await salvarEstante([
          ...estante,
          {
            ...livro,
            status: select.value,
            favorito: false
          }
        ]);

        if (sucesso) {
          $("resultadosEstante").replaceChildren();
          $("termoEstante").value = "";

          filtroAtual = "todos";
          renderEstante();

          aviso("Livro adicionado à sua estante!");

        } else {
          adicionar.disabled = false;
        }
      },
      "estante-adicionar"
    );

    adicionar.disabled = Boolean(existente);

    info.append(
      titulo,
      autor,
      select,
      adicionar
    );

    card.append(capa, info);

    return card;
  }

  function atualizarContadores() {
    $("contador-todos").textContent = estante.length;

    $("contador-lidos").textContent =
      estante.filter(l => l.status === "lidos").length;

    $("contador-lendo").textContent =
      estante.filter(l => l.status === "lendo").length;

    $("contador-quero").textContent =
      estante.filter(l => l.status === "quero").length;

    const favoritos = estante.filter(l => l.favorito);

    $("contador-favoritos").textContent =
      favoritos.length === 1
        ? "1 livro"
        : `${favoritos.length} livros`;
  }

  function atualizarFiltros() {
    document.querySelectorAll(".estante-filtro").forEach(b => {
      const ativo = b.dataset.filtro === filtroAtual;

      b.classList.toggle("ativo", ativo);

      b.setAttribute(
        "aria-pressed",
        String(ativo)
      );
    });
  }

  function renderEstante() {
    const alvo = $("estante-livros");
    const alvoFavoritos = $("estante-favoritos");

    alvo.replaceChildren();
    alvoFavoritos.replaceChildren();

    atualizarContadores();
    atualizarFiltros();

    const livros = filtroAtual === "todos"
      ? estante
      : estante.filter(l => l.status === filtroAtual);

    const mensagens = {
      todos: "Sua estante ainda está vazia. Adicione suas próximas histórias!",
      lidos: "Você ainda não adicionou livros concluídos.",
      lendo: "Nenhuma leitura em andamento por enquanto.",
      quero: "Sua lista de próximas leituras está vazia."
    };

    if (!livros.length) {
      alvo.append(
        elemento(
          "p",
          mensagens[filtroAtual],
          "estante-vazia"
        )
      );

    } else {
      livros.forEach(livro => {
        alvo.append(criarCardLivro(livro));
      });
    }

    const favoritos = estante.filter(l => l.favorito);

    if (!favoritos.length) {
      alvoFavoritos.append(
        elemento(
          "p",
          "Marque seus livros com um coração para adicioná-los aos favoritos.",
          "estante-vazia"
        )
      );

    } else {
      favoritos.forEach(livro => {
        alvoFavoritos.append(
          criarCardFavorito(livro)
        );
      });
    }

    $("perfil-livro-favorito").textContent =
      favoritos.map(l => l.titulo).join(" · ") ||
      usuario.livroFavorito ||
      "Ainda não escolhido";
  }

  document.querySelectorAll(".estante-filtro").forEach(b => {
    b.addEventListener("click", () => {
      if (!pronta) {
        return;
      }

      filtroAtual = b.dataset.filtro;

      fecharMenus();
      renderEstante();
    });
  });

  document.addEventListener("click", e => {
    if (!e.target.closest(".estante-menu-container")) {
      fecharMenus();
    }
  });

  document.addEventListener("keydown", e => {
    if (e.key === "Escape") {
      fecharMenus();
    }
  });

  async function buscarLivros(termo) {
    try {
      const resposta = await fetch(
        "https://openlibrary.org/search.json" +
        "?limit=12" +
        "&fields=key,title,author_name,cover_i" +
        "&q=" + encodeURIComponent(termo)
      );

      if (!resposta.ok) {
        throw new Error();
      }

      const dados = await resposta.json();

      const livros = (dados.docs || [])
        .filter(d => d.key && d.title)
        .map(d => ({
          id: d.key,
          titulo: d.title.slice(0, 250),
          autor: (d.author_name || [])
            .join(", ")
            .slice(0, 250),
          capa: d.cover_i
            ? `https://covers.openlibrary.org/b/id/${d.cover_i}-M.jpg`
            : ""
        }));

      if (livros.length) {
        return livros;
      }

    } catch { }

    const resposta = await fetch(
      "https://www.googleapis.com/books/v1/volumes" +
      "?maxResults=12&q=" +
      encodeURIComponent(termo)
    );

    if (!resposta.ok) {
      throw new Error("Não foi possível pesquisar livros.");
    }

    const dados = await resposta.json();

    return (dados.items || [])
      .filter(d => d.id && d.volumeInfo?.title)
      .map(d => ({
        id: "google-" + d.id,
        titulo: d.volumeInfo.title.slice(0, 250),
        autor: (d.volumeInfo.authors || [])
          .join(", ")
          .slice(0, 250),
        capa: (
          d.volumeInfo.imageLinks?.thumbnail || ""
        ).replace(/^http:/, "https:")
      }));
  }

  $("buscaEstante").addEventListener("submit", async e => {
    e.preventDefault();

    if (!pronta) {
      aviso("Aguarde o carregamento do perfil.");
      return;
    }

    const termo = $("termoEstante").value.trim();

    if (!termo) {
      return;
    }

    const alvo = $("resultadosEstante");
    const buscar = $("buscaEstante").querySelector("button");

    alvo.replaceChildren();

    buscar.disabled = true;
    buscar.textContent = "Buscando...";

    aviso("Buscando livros...");

    try {
      const livros = await buscarLivros(termo);

      alvo.replaceChildren();

      if (!livros.length) {
        aviso("Nenhum livro encontrado.");
        return;
      }

      livros.forEach(livro => {
        alvo.append(
          criarCardResultado(livro)
        );
      });

      aviso("Escolha um livro para adicionar à sua estante.");

    } catch {
      aviso("Não foi possível pesquisar livros. Tente novamente.");

    } finally {
      buscar.disabled = false;
      buscar.textContent = "Buscar livros";
    }
  });

  $("termoEstante").addEventListener("input", () => {
    if (!$("termoEstante").value.trim()) {
      $("resultadosEstante").replaceChildren();
      aviso("");
    }
  });

  $("btnEditarPerfil").addEventListener("click", () => {
    $("secaoEditar").hidden = false;

    $("secaoEditar").scrollIntoView({
      behavior: "smooth"
    });
  });

  $("btnCancelarEdicao").addEventListener("click", () => {
    fotoNova = undefined;

    $("perfil-arquivo").value = "";
    $("secaoEditar").hidden = true;
    $("perfil-retorno").textContent = "";

    preencher(usuario);
    renderEstante();
  });

  $("perfil-arquivo").addEventListener("change", () => {
    const arquivo = $("perfil-arquivo").files?.[0];

    if (!arquivo) {
      return;
    }

    const formatos = [
      "image/png",
      "image/jpeg",
      "image/webp"
    ];

    if (
      !formatos.includes(arquivo.type) ||
      arquivo.size > 500 * 1024
    ) {
      $("perfil-retorno").textContent =
        "Escolha JPG, PNG ou WebP de até 500 KB.";

      return;
    }

    const leitor = new FileReader();

    leitor.onload = () => {
      fotoNova = leitor.result;

      $("perfil-avatar-editar").src = fotoNova;

      $("perfil-retorno").textContent =
        "Foto selecionada. Salve para aplicar.";
    };

    leitor.readAsDataURL(arquivo);
  });

  $("formPerfil").addEventListener("submit", async e => {
    e.preventDefault();

    if (!pronta || salvando) {
      return;
    }

    const apelido = $("perfil-apelido").value.trim();
    const nome = $("perfil-nome-input").value.trim();

    if (!/^[\p{L}\p{N}_.-]{3,24}$/u.test(apelido)) {
      $("perfil-retorno").textContent =
        "O @usuário deve ter de 3 a 24 caracteres, sem espaços.";

      return;
    }

    const generosFavoritos = Array.from(
      $("perfil-generos-input").selectedOptions
    ).map(op => op.value);

    if (generosFavoritos.length > 3) {
      $("perfil-retorno").textContent =
        "Selecione no máximo 3 gêneros.";

      return;
    }

    salvando = true;

    const salvar = $("formPerfil").querySelector(
      'button[type="submit"]'
    );

    salvar.disabled = true;

    try {
      const dados = {
        apelido,
        nome,
        bio: $("perfil-bio-input").value,
        livroFavorito: $("perfil-livro-input").value,
        lendoAtualmente: $("perfil-lendo-input").value,
        generosFavoritos
      };

      if (fotoNova) {
        dados.foto = fotoNova;
      }

      const atualizado = await requisicao(
        "/api/leitores/perfil",
        {
          method: "PUT",
          body: JSON.stringify(dados)
        }
      );

      atualizarUsuario(atualizado);

      if (Array.isArray(atualizado.estante)) {
        estante = atualizado.estante;
      }

      fotoNova = undefined;

      $("perfil-arquivo").value = "";

      preencher(atualizado);
      renderEstante();

      $("perfil-retorno").textContent =
        "Perfil atualizado com sucesso!";

    } catch (erro) {
      $("perfil-retorno").textContent = erro.message;

    } finally {
      salvando = false;
      salvar.disabled = false;
    }
  });

  function sair() {
    if (!confirm("Deseja realmente sair da sua conta Lontrinos?")) {
      return;
    }

    limparSessao();

    location.replace("login.html");
  }

  $("btnSairPerfil").addEventListener("click", sair);
  $("btnSair")?.addEventListener("click", sair);

  $("btnExcluirConta").addEventListener("click", async () => {
    if (salvando) {
      return;
    }

    if (!confirm(
      "Deseja excluir sua conta permanentemente? Essa ação não pode ser desfeita."
    )) {
      return;
    }

    const confirmacao = prompt(
      "Para confirmar a exclusão definitiva, digite EXCLUIR:"
    );

    if (confirmacao !== "EXCLUIR") {
      return;
    }

    salvando = true;

    try {
      await requisicao("/api/leitores/perfil", {
        method: "DELETE",
        body: JSON.stringify({
          confirmacao
        })
      });

      limparSessao();

      location.replace("index.html");

    } catch (erro) {
      alert(erro.message);

    } finally {
      salvando = false;
    }
  });

  async function carregarMinhasResenhas() {
    const alvo = $("perfil-resenhas");

    try {
      const resposta = await requisicao(
        "/api/resenhas/listar"
      );

      const lista = (
        Array.isArray(resposta)
          ? resposta
          : resposta.resenhas || []
      ).filter(r =>
        Number(r.usuarioId || r.usuario?.id) ===
        Number(usuario.id)
      );

      alvo.replaceChildren();

      if (!lista.length) {
        const vazio = elemento(
          "div",
          undefined,
          "perfil-vazio"
        );

        vazio.append(
          elemento("span", "✦"),
          elemento("h3", "Sua próxima resenha começa aqui"),
          elemento(
            "p",
            "Compartilhe suas opiniões sobre os livros que marcaram suas leituras."
          )
        );

        alvo.append(vazio);

        return;
      }

      lista.forEach(r => {
        const card = elemento(
          "article",
          undefined,
          "perfil-resenha-item"
        );

        const img = elemento("img");

        img.src =
          r.livro?.capa ||
          "assets/logoLontrino.png";

        img.alt = "Capa do livro";
        img.loading = "lazy";

        img.addEventListener("error", () => {
          if (!img.src.endsWith("logoLontrino.png")) {
            img.src = "assets/logoLontrino.png";
          }
        });

        const info = elemento("div");

        const titulo = elemento(
          "h3",
          r.livro?.titulo || "Livro"
        );

        const n = Math.max(
          0,
          Math.min(
            5,
            Math.round(Number(r.nota || 0) / 2)
          )
        );

        const nota = elemento(
          "p",
          "★".repeat(n) + "☆".repeat(5 - n)
        );

        const texto = elemento(
          "p",
          r.spoiler
            ? "Esta resenha contém spoilers. Veja na página de resenhas."
            : r.texto || ""
        );

        info.append(
          titulo,
          nota,
          texto
        );

        card.append(img, info);

        alvo.append(card);
      });

    } catch (erro) {
      alvo.replaceChildren();

      alvo.append(
        elemento(
          "p",
          "Não foi possível carregar suas resenhas: " +
          erro.message,
          "estante-vazia"
        )
      );
    }
  }

  async function carregarPerfil() {
    preencher(usuario);

    try {
      const u = await requisicao(
        "/api/leitores/perfil"
      );

      atualizarUsuario(u);

      preencher(u);

      estante = Array.isArray(u.estante)
        ? u.estante
        : [];

      pronta = true;

      renderEstante();

    } catch (erro) {
      $("perfil-retorno").textContent = erro.message;

      aviso(erro.message);

      $("estante-livros").replaceChildren(
        elemento(
          "p",
          "Não foi possível carregar sua estante.",
          "estante-vazia"
        )
      );
    }

    carregarMinhasResenhas();
  }

  carregarPerfil();

})();

function carregarMinhasCompras() {
  const container = document.getElementById("perfil-compras");

  if (!container) return;

  let pedidos = [];
  let usuarioAtual;

  try {
    usuarioAtual = JSON.parse(
      localStorage.getItem("usuarioLogado") || "null"
    );

    pedidos = JSON.parse(
      localStorage.getItem("lontrinosPedidos") || "[]"
    );
  } catch {
    pedidos = [];
  }

  pedidos = Array.isArray(pedidos) ? pedidos : [];

  pedidos = pedidos.filter(pedido =>
    usuarioAtual?.id &&
    String(pedido.usuarioId) === String(usuarioAtual.id)
  );

  const formatar = valor => Number(valor || 0).toLocaleString("pt-BR", {
    style: "currency",
    currency: "BRL"
  });

  const escapar = texto => String(texto ?? "").replace(/[&<>"']/g, c => ({
    "&": "&amp;",
    "<": "&lt;",
    ">": "&gt;",
    '"': "&quot;",
    "'": "&#39;"
  }[c]));

  function valorNumerico(valor) {
    if (typeof valor === "number") return valor;

    let texto = String(valor || "0").replace(/[^\d,.]/g, "");

    if (texto.includes(",")) {
      texto = texto.replace(/\./g, "").replace(",", ".");
    }

    return Number(texto) || 0;
  }

  if (!pedidos.length) {
    container.innerHTML = `
            <div class="perfil-compras-vazio">
                <span>🛍️</span>
                <p>Você ainda não realizou nenhuma compra.</p>
                <p>Conheça os produtos exclusivos da nossa loja!</p>
            </div>
        `;

    return;
  }

  pedidos.sort((a, b) => new Date(b.data) - new Date(a.data));

  container.innerHTML = pedidos.map(pedido => {

    const data = new Date(pedido.data).toLocaleDateString("pt-BR");

    const produtos = (pedido.produtos || []).map(item => {

      const quantidade = Number(item.quantidade) || 1;

      return `
                <div class="perfil-compra-item">

                    <img src="${escapar(item.imagem || "assets/logoLontrino.png")}"
                         alt="${escapar(item.nome)}">

                    <div class="perfil-compra-info">
                        <h3>${escapar(item.nome)}</h3>
                        <p>Quantidade: ${quantidade}</p>
                        <p>${formatar(valorNumerico(item.preco))} por unidade</p>
                    </div>

                    <strong class="perfil-compra-preco">
                        ${formatar(valorNumerico(item.preco) * quantidade)}
                    </strong>

                </div>
            `;

    }).join("");

    return `
            <article class="perfil-pedido">

                <div class="perfil-pedido-topo">

                    <div>
                        <span>NÚMERO DO PEDIDO</span>
                        <strong>${escapar(pedido.numero)}</strong>
                    </div>

                    <div>
                        <span>DATA DO PEDIDO</span>
                        <strong>${data}</strong>
                    </div>

                    <div>
                        <span>FORMA DE PAGAMENTO</span>
                        <strong>${escapar(pedido.pagamento)}</strong>
                    </div>

                    <div class="perfil-pedido-status">
                        ✓ Pedido registrado
                    </div>

                </div>

                <div class="perfil-pedido-produtos">
                    ${produtos}
                </div>

                <div class="perfil-pedido-rodape">

                    <div>
                        <span>Subtotal</span>
                        <strong>${formatar(pedido.subtotal)}</strong>
                    </div>

                    <div>
                        <span>Frete</span>
                        <strong>
                            ${Number(pedido.frete) === 0
        ? "Grátis"
        : formatar(pedido.frete)}
                        </strong>
                    </div>

                    <div>
                        <span>Total do pedido</span>
                        <strong class="perfil-pedido-total">
                            ${formatar(pedido.total)}
                        </strong>
                    </div>

                </div>

            </article>
        `;

  }).join("");
}

document.addEventListener("DOMContentLoaded", carregarMinhasCompras);