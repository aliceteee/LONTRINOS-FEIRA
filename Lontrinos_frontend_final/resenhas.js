let livroSelecionado = null;
let notaSelecionada = 0;
let resenhaParaExcluir = null;
let resenhasComunidade = [];
let tempoBuscaLivro;
let controladorBuscaLivro;

const exemplosResenhas = [
    {
        id: "exemplo-1",
        exemplo: true,
        titulo: "Uma história impossível de esquecer",
        texto: "Uma leitura delicada e envolvente sobre memória, liberdade e as conexões que construímos ao longo da vida. A escrita é maravilhosa e os personagens permanecem com você mesmo depois da última página.",
        nota: 10,
        spoiler: false,
        data: "2026-11-29T14:30:00",
        usuario: {
            nome: "Mariana Ferreira",
            apelido: "marileitora",
            foto: ""
        },
        livro: {
            titulo: "A Invisível Vida de Addie LaRue",
            autor: "V. E. Schwab",
            capa: "https://covers.openlibrary.org/b/isbn/9780765387561-M.jpg"
        }
    },
    {
        id: "exemplo-2",
        exemplo: true,
        titulo: "Uma leitura que provoca reflexões",
        texto: "Apesar de ser uma história curta, consegue transmitir sentimentos complexos sobre solidão, pertencimento e as relações familiares. É um daqueles livros que fazem pensar por muito tempo.",
        nota: 8,
        spoiler: false,
        data: "2026-11-28T16:45:00",
        usuario: {
            nome: "Rafael Monteiro",
            apelido: "rafaentre livros".replace(" ", ""),
            foto: ""
        },
        livro: {
            titulo: "A Metamorfose",
            autor: "Franz Kafka",
            capa: "https://covers.openlibrary.org/b/isbn/9780553213690-M.jpg"
        }
    },
    {
        id: "exemplo-3",
        exemplo: true,
        titulo: "Um clássico apaixonante",
        texto: "Elizabeth é uma protagonista incrível. Adorei acompanhar o desenvolvimento dos personagens e perceber como as primeiras impressões podem ser completamente equivocadas. Recomendo muito!",
        nota: 10,
        spoiler: false,
        data: "2026-11-27T10:20:00",
        usuario: {
            nome: "Beatriz Santos",
            apelido: "bealiteraria",
            foto: ""
        },
        livro: {
            titulo: "Orgulho e Preconceito",
            autor: "Jane Austen",
            capa: "https://covers.openlibrary.org/b/isbn/9780141439518-M.jpg"
        }
    }
];

function formatarDataResenha(data) {
    if (!data) return "";

    const dataFormatada = new Date(data);

    if (Number.isNaN(dataFormatada.getTime())) {
        return "";
    }

    return dataFormatada.toLocaleDateString("pt-BR");
}

function gerarEstrelasResenha(nota) {
    const quantidade = Math.max(
        0,
        Math.min(5, Math.round(Number(nota) / 2))
    );

    return "★".repeat(quantidade) + "☆".repeat(5 - quantidade);
}

function normalizarResenha(resenha) {
    return {
        id: resenha.id,
        exemplo: resenha.exemplo === true,
        usuarioId: resenha.usuarioId || resenha.usuario?.id,
        nome: resenha.usuario?.nome || "Leitor",
        apelido: resenha.usuario?.apelido || "",
        foto: resenha.usuario?.foto || "",
        livro: resenha.livro?.titulo || "Livro não informado",
        autor: resenha.livro?.autor || "Autor não informado",
        capa: resenha.livro?.capa || "assets/logoLontrino.png",
        titulo: resenha.titulo || "",
        texto: resenha.texto || "",
        nota: Number(resenha.nota || 0),
        spoiler: resenha.spoiler === true,
        data: resenha.data
    };
}

function podeExcluirResenha(resenha) {
    const usuario = getUsuario();

    return Boolean(
        usuario?.id &&
        resenha.usuarioId &&
        !resenha.exemplo &&
        Number(usuario.id) === Number(resenha.usuarioId)
    );
}

function criarCardResenha(item) {
    const resenha = normalizarResenha(item);

    const card = document.createElement("article");
    card.className = "card-resenha resenha-card";

    const inicial = escapeHTML(
        resenha.nome.charAt(0).toUpperCase()
    );

    const avatar = resenha.foto
        ? `<img src="${escapeHTML(resenha.foto)}" alt="Foto de perfil">`
        : `<span>${inicial}</span>`;

    const menu = podeExcluirResenha(resenha)
        ? `
            <div class="menu-resenha-container">
                <button
                    type="button"
                    class="btn-menu-resenha"
                    aria-label="Opções da resenha"
                    aria-expanded="false"
                >
                    ⋯
                </button>

                <div class="menu-opcoes-resenha" hidden>
                    <button
                        type="button"
                        class="btn-excluir-resenha"
                    >
                        Excluir resenha
                    </button>
                </div>
            </div>
        `
        : "";

    card.innerHTML = `
        <div class="resenha-topo">
            <div class="resenha-usuario">
                <div class="avatar-resenha">
                    ${avatar}
                </div>

                <div class="dados-usuario-resenha">
                    <strong>${escapeHTML(resenha.nome)}</strong>

                    ${
                        resenha.apelido
                            ? `<span>@${escapeHTML(resenha.apelido)}</span>`
                            : ""
                    }

                    <small>
                        ${formatarDataResenha(resenha.data)}
                    </small>
                </div>
            </div>

            ${menu}
        </div>

        <div class="resenha-livro">
            <img
                class="capa-resenha"
                src="${escapeHTML(resenha.capa)}"
                alt="Capa do livro"
                loading="lazy"
            >

            <div class="dados-livro-resenha">
                <h3>${escapeHTML(resenha.livro)}</h3>
                <p>${escapeHTML(resenha.autor)}</p>

                <div class="estrelas-resenha">
                    ${gerarEstrelasResenha(resenha.nota)}
                </div>
            </div>
        </div>

        <div class="conteudo-resenha">
            <h3>${escapeHTML(resenha.titulo)}</h3>

            ${
                resenha.spoiler
                    ? `
                        <div class="aviso-spoiler">
                            <span>Esta resenha contém spoilers.</span>

                            <button
                                type="button"
                                class="btn-revelar-spoiler"
                            >
                                Mostrar resenha
                            </button>
                        </div>

                        <p class="texto-resenha" hidden>
                            ${escapeHTML(resenha.texto.trim())}
                        </p>
                    `
                    : `
                        <p class="texto-resenha">
                            ${escapeHTML(resenha.texto.trim())}
                        </p>
                    `
            }

            
        </div>
    `;

    const capa = card.querySelector(".capa-resenha");

    capa.addEventListener("error", () => {
        capa.src = "assets/logoLontrino.png";
    }, { once: true });

    const btnMenu = card.querySelector(".btn-menu-resenha");
    const menuOpcoes = card.querySelector(".menu-opcoes-resenha");
    const btnExcluir = card.querySelector(".btn-excluir-resenha");

    if (btnMenu && menuOpcoes) {
        btnMenu.addEventListener("click", event => {
            event.stopPropagation();

            const estavaAberto = !menuOpcoes.hidden;

            fecharMenusResenhas();

            menuOpcoes.hidden = estavaAberto;

            btnMenu.setAttribute(
                "aria-expanded",
                String(!estavaAberto)
            );
        });
    }

    if (btnExcluir) {
        btnExcluir.addEventListener("click", event => {
            event.stopPropagation();

            fecharMenusResenhas();
            abrirConfirmacaoExclusao(resenha);
        });
    }

    const btnSpoiler = card.querySelector(".btn-revelar-spoiler");
    const textoResenha = card.querySelector(".texto-resenha");

    if (btnSpoiler && textoResenha) {
        btnSpoiler.addEventListener("click", () => {
            textoResenha.hidden = !textoResenha.hidden;

            btnSpoiler.textContent = textoResenha.hidden
                ? "Mostrar resenha"
                : "Ocultar resenha";
        });
    }

    return card;
}

function fecharMenusResenhas() {
    document.querySelectorAll(".menu-opcoes-resenha")
        .forEach(menu => {
            menu.hidden = true;
        });

    document.querySelectorAll(".btn-menu-resenha")
        .forEach(botao => {
            botao.setAttribute("aria-expanded", "false");
        });
}

function renderizarResenhas() {
    const grid = document.getElementById("gridResenhas");

    if (!grid) return;

    const busca = (
        document.getElementById("buscaResenhas")?.value || ""
    ).toLowerCase().trim();

    const filtro = document.getElementById("filtroResenhas")?.value;

    let lista = [
        ...resenhasComunidade,
        ...exemplosResenhas
    ];

    if (busca) {
        lista = lista.filter(item => {
            const resenha = normalizarResenha(item);

            return [
                resenha.titulo,
                resenha.texto,
                resenha.nome,
                resenha.apelido,
                resenha.livro,
                resenha.autor
            ].some(valor =>
                String(valor).toLowerCase().includes(busca)
            );
        });
    }

    if (filtro === "maior-nota") {
        lista.sort((a, b) => Number(b.nota) - Number(a.nota));
    } else if (filtro === "menor-nota") {
        lista.sort((a, b) => Number(a.nota) - Number(b.nota));
    } else {
        lista.sort((a, b) => new Date(b.data) - new Date(a.data));
    }

    const gridComunidade = document.getElementById("gridResenhasExemplos");
    const minhas = lista.filter(item => podeExcluirResenha(normalizarResenha(item)));
    const comunidade = lista.filter(item => !podeExcluirResenha(normalizarResenha(item)));

    preencherGradeResenhas(grid, minhas, busca
        ? "Nenhuma resenha sua corresponde à pesquisa."
        : getUsuario()?.id ? "Você ainda não publicou nenhuma resenha." : "Entre na sua conta para ver suas resenhas.");
    preencherGradeResenhas(gridComunidade, comunidade, "Nenhuma resenha encontrada.");
}

function preencherGradeResenhas(grid, lista, mensagem) {
    if (!grid) return;
    grid.innerHTML = "";

    if (!lista.length) {
        const aviso = document.createElement("p");
        aviso.className = "estado-carregamento";
        aviso.textContent = mensagem;
        grid.appendChild(aviso);
        return;
    }

    lista.forEach(item => grid.appendChild(criarCardResenha(item)));
}

async function carregarResenhas() {
    try {
        const resposta = await api("/api/resenhas/listar");

        resenhasComunidade = Array.isArray(resposta)
            ? resposta
            : resposta.resenhas || [];

        renderizarResenhas();

    } catch (erro) {
        console.error("Erro ao carregar resenhas:", erro.message);

        renderizarResenhas();

        const grid = document.getElementById("gridResenhasExemplos");

        if (grid) {
            const aviso = document.createElement("p");

            aviso.className = "estado-carregamento";
            aviso.textContent = "Não foi possível carregar as publicações da comunidade.";

            grid.prepend(aviso);
        }
    }
}

function abrirModalResenha() {
    const usuario = getUsuario();

    if (!usuario?.id || !getToken()) {
        const entrar = confirm(
            "Você precisa entrar na sua conta para escrever uma resenha. Deseja fazer login?"
        );

        if (entrar) {
            window.location.href = "login.html";
        }

        return;
    }

    limparFormularioResenha();

    document.getElementById("modalResenha").showModal();
}

function fecharModalResenha() {
    document.getElementById("modalResenha").close();

    limparFormularioResenha();
}

function limparFormularioResenha() {
    document.getElementById("formResenha").reset();

    removerLivroSelecionado();
    selecionarNotaResenha(0);

    document.getElementById("contadorResenha").textContent = "0/3000";
    document.getElementById("mensagemResenha").textContent = "";
}

function selecionarNotaResenha(nota) {
    notaSelecionada = Number(nota);

    document.getElementById("notaLivro").value = notaSelecionada;

    const estrelas = document.querySelectorAll(
        "#avaliacaoEstrelas button"
    );

    estrelas.forEach(estrela => {
        const ativa = Number(estrela.dataset.nota) <= notaSelecionada;

        estrela.classList.toggle("ativa", ativa);
        estrela.setAttribute("aria-pressed", String(ativa));
    });

    const descricoes = {
        0: "Selecione uma avaliação.",
        1: "Não gostei",
        2: "Poderia ser melhor",
        3: "Gostei",
        4: "Muito bom",
        5: "Amei!"
    };

    document.getElementById("descricaoAvaliacao").textContent =
        descricoes[notaSelecionada];
}

async function buscarLivrosParaResenha(termo) {
    const resultados = document.getElementById(
        "resultadosLivrosResenha"
    );

    if (controladorBuscaLivro) {
        controladorBuscaLivro.abort();
    }

    if (termo.length < 3) {
        resultados.innerHTML = "";
        return;
    }

    controladorBuscaLivro = new AbortController();

    resultados.innerHTML = `
        <p class="estado-carregamento">
            Buscando livros...
        </p>
    `;

    try {
        const parametros = new URLSearchParams({
            q: termo,
            lang: "pt",
            limit: "8",
            fields: "key,title,author_name,cover_i,first_publish_year,language"
        });

        const resposta = await fetch(
            `https://openlibrary.org/search.json?${parametros}`,
            {
                signal: controladorBuscaLivro.signal
            }
        );

        if (!resposta.ok) {
            throw new Error("Erro ao pesquisar livros.");
        }

        const dados = await resposta.json();

        resultados.innerHTML = "";

        if (!dados.docs?.length) {
            resultados.innerHTML = `
                <p class="estado-carregamento">
                    Nenhum livro encontrado.
                </p>
            `;

            return;
        }

        dados.docs.forEach(item => {
            const livro = normalizarLivro(item);

            const botao = document.createElement("button");

            botao.type = "button";
            botao.className = "resultado-livro-resenha";

            botao.innerHTML = `
                <img
                    src="${escapeHTML(livro.capa || "assets/logoLontrino.png")}"
                    alt="Capa do livro"
                >

                <div>
                    <strong>${escapeHTML(livro.titulo)}</strong>
                    <span>${escapeHTML(livro.autor)}</span>
                    <small>${escapeHTML(String(livro.ano || ""))}</small>
                </div>
            `;

            botao.querySelector("img").addEventListener("error", event => {
                event.target.src = "assets/logoLontrino.png";
            }, { once: true });

            botao.addEventListener("click", () => {
                selecionarLivroResenha(livro);
            });

            resultados.appendChild(botao);
        });

    } catch (erro) {
        if (erro.name === "AbortError") return;

        resultados.innerHTML = `
            <p class="estado-carregamento">
                Não foi possível pesquisar os livros.
                Tente novamente.
            </p>
        `;
    }
}

function selecionarLivroResenha(livro) {
    livroSelecionado = livro;

    document.getElementById("capaLivroResenha").src =
        livro.capa || "assets/logoLontrino.png";

    document.getElementById("nomeLivroResenha").textContent =
        livro.titulo;

    document.getElementById("autorLivroResenha").textContent =
        livro.autor;

    document.getElementById("anoLivroResenha").textContent =
        livro.ano || "";

    document.getElementById("livroSelecionadoResenha").hidden = false;
    document.getElementById("buscarLivroResenha").hidden = true;

    document.getElementById("resultadosLivrosResenha").innerHTML = "";
}

function removerLivroSelecionado() {
    livroSelecionado = null;

    clearTimeout(tempoBuscaLivro);

    if (controladorBuscaLivro) {
        controladorBuscaLivro.abort();
    }

    document.getElementById("livroSelecionadoResenha").hidden = true;

    const campoBusca = document.getElementById("buscarLivroResenha");

    campoBusca.hidden = false;
    campoBusca.value = "";

    document.getElementById("resultadosLivrosResenha").innerHTML = "";
}

async function publicarResenha(event) {
    event.preventDefault();

    const mensagem = document.getElementById("mensagemResenha");
    const botao = document.getElementById("btnPublicarResenha");

    const titulo = document.getElementById("tituloResenha").value.trim();
    const texto = document.getElementById("corpoResenha").value.trim();
    const spoiler = document.getElementById("spoilerResenha").checked;

    mensagem.textContent = "";

    if (!livroSelecionado) {
        mensagem.textContent = "Selecione um livro.";
        return;
    }

    if (!notaSelecionada) {
        mensagem.textContent = "Selecione uma avaliação.";
        return;
    }

    if (!titulo || !texto) {
        mensagem.textContent = "Preencha o título e a resenha.";
        return;
    }

    if (!getUsuario()?.id || !getToken()) {
        mensagem.textContent = "Faça login novamente.";
        return;
    }

    botao.disabled = true;
    botao.textContent = "Publicando...";

    try {
        await api("/api/resenhas/cadastrar", {
            method: "POST",
            body: JSON.stringify({
                livroChave: livroSelecionado.chave,
                livroTitulo: livroSelecionado.titulo,
                livroAutor: livroSelecionado.autor,
                livroCapa: livroSelecionado.capa,
                livroAno: livroSelecionado.ano,
                titulo,
                texto,
                nota: notaSelecionada * 2,
                spoiler
            })
        });

        fecharModalResenha();

        await carregarResenhas();

    } catch (erro) {
        mensagem.textContent =
            erro.message || "Não foi possível publicar a resenha.";

    } finally {
        botao.disabled = false;
        botao.textContent = "Publicar Resenha";
    }
}

function abrirConfirmacaoExclusao(resenha) {
    if (!podeExcluirResenha(resenha)) return;

    resenhaParaExcluir = resenha.id;

    document.getElementById("modalExcluirResenha").showModal();
}

function fecharConfirmacaoExclusao() {
    resenhaParaExcluir = null;

    document.getElementById("modalExcluirResenha").close();
}

async function confirmarExclusaoResenha() {
    if (!resenhaParaExcluir) return;

    const item = resenhasComunidade.find(
        resenha => Number(resenha.id) === Number(resenhaParaExcluir)
    );

    if (!item || !podeExcluirResenha(normalizarResenha(item))) {
        fecharConfirmacaoExclusao();
        return;
    }

    const botao = document.getElementById("btnConfirmarExclusao");
    const cancelar = document.getElementById("btnCancelarExclusao");

    botao.disabled = true;
    cancelar.disabled = true;
    botao.textContent = "Excluindo...";

    try {
        await api(
            `/api/resenhas/excluir/${resenhaParaExcluir}`,
            {
                method: "DELETE"
            }
        );

        resenhasComunidade = resenhasComunidade.filter(
            resenha => Number(resenha.id) !== Number(resenhaParaExcluir)
        );

        fecharConfirmacaoExclusao();
        renderizarResenhas();

    } catch (erro) {
        alert(
            erro.message || "Não foi possível excluir a resenha."
        );

    } finally {
        botao.disabled = false;
        cancelar.disabled = false;
        botao.textContent = "Excluir";
    }
}

document.addEventListener("DOMContentLoaded", () => {
    const grid = document.getElementById("gridResenhas");

    if (!grid) return;

    carregarResenhas();

    document.getElementById("btnAbrirModal")
        .addEventListener("click", abrirModalResenha);

    document.getElementById("btnFecharModal")
        .addEventListener("click", fecharModalResenha);

    document.getElementById("btnCancelarResenha")
        .addEventListener("click", fecharModalResenha);

    document.getElementById("formResenha")
        .addEventListener("submit", publicarResenha);

    document.getElementById("removerLivroResenha")
        .addEventListener("click", removerLivroSelecionado);

    document.getElementById("buscaResenhas")
        .addEventListener("input", renderizarResenhas);

    document.getElementById("filtroResenhas")
        .addEventListener("change", renderizarResenhas);

    document.getElementById("btnCancelarExclusao")
        .addEventListener("click", fecharConfirmacaoExclusao);

    document.getElementById("btnConfirmarExclusao")
        .addEventListener("click", confirmarExclusaoResenha);

    document.getElementById("buscarLivroResenha")
        .addEventListener("input", event => {
            clearTimeout(tempoBuscaLivro);

            const termo = event.target.value.trim();

            if (controladorBuscaLivro) {
                controladorBuscaLivro.abort();
            }

            tempoBuscaLivro = setTimeout(() => {
                buscarLivrosParaResenha(termo);
            }, 500);
        });

    document.querySelectorAll("#avaliacaoEstrelas button")
        .forEach(estrela => {
            estrela.addEventListener("click", () => {
                selecionarNotaResenha(estrela.dataset.nota);
            });
        });

    document.getElementById("corpoResenha")
        .addEventListener("input", event => {
            document.getElementById("contadorResenha").textContent =
                `${event.target.value.length}/3000`;
        });

    document.getElementById("modalExcluirResenha")
        .addEventListener("cancel", event => {
            event.preventDefault();

            if (!document.getElementById("btnConfirmarExclusao").disabled) {
                fecharConfirmacaoExclusao();
            }
        });

    document.addEventListener("click", event => {
        if (!event.target.closest(".menu-resenha-container")) {
            fecharMenusResenhas();
        }
    });
});document.addEventListener("DOMContentLoaded", () => {
    if (new URLSearchParams(location.search).get("escrever") === "1") abrirModalResenha();
});
