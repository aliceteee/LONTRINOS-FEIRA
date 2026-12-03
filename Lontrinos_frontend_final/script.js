const API_URL = "http://localhost:3000";

const getUsuario = () => {
    try {
        return JSON.parse(localStorage.getItem("usuarioLogado") || "null");
    } catch {
        return null;
    }
};

const getToken = () => localStorage.getItem("tokenLontrinos");

const escapeHTML = value => String(value ?? "").replace(/[&<>"']/g, c => ({
    "&": "&amp;",
    "<": "&lt;",
    ">": "&gt;",
    '"': "&quot;",
    "'": "&#39;"
}[c]));

async function api(path, options = {}) {
    const headers = {
        "Content-Type": "application/json",
        ...(options.headers || {})
    };

    if (getToken()) {
        headers.Authorization = `Bearer ${getToken()}`;
    }

    const response = await fetch(`${API_URL}${path}`, {
        ...options,
        headers
    });

    const data = await response.json().catch(() => ({}));

    if (!response.ok || data.erro) {
        throw new Error(
            data.erro ||
            data.mensagem ||
            data.message ||
            "Não foi possível concluir a operação."
        );
    }

    return data;
}

const formatarPreco = valor => Number(valor || 0).toLocaleString("pt-BR", {
    style: "currency",
    currency: "BRL"
});

const lerListaLocal = chave => {
    try {
        const valor = JSON.parse(localStorage.getItem(chave) || "[]");
        return Array.isArray(valor) ? valor : [];
    } catch {
        return [];
    }
};

async function carregarLivrosFrontend() {
    const grade = document.getElementById("gradeLivros");

    if (!grade) return;

    try {
        grade.innerHTML = "<p class='estado-carregamento'>Carregando livros da estante...</p>";

        const response = await fetch(
            "https://openlibrary.org/subjects/fiction.json?limit=12"
        );

        const data = await response.json();
        const livros = data.works || [];

        grade.replaceChildren();

        if (!livros.length) {
            grade.innerHTML = "<p class='estado-carregamento'>Nenhum livro encontrado.</p>";
            return;
        }

        livros.forEach(item => {
            const titulo = item.title || "Título não disponível";

            const autor = item.authors && item.authors.length > 0
                ? item.authors[0].name
                : "Autor desconhecido";

            let capa = "assets/logoLontrino.png";

            if (item.cover_id) {
                capa = `https://covers.openlibrary.org/b/id/${item.cover_id}-M.jpg`;
            }

            const card = document.createElement("article");
            card.className = "livro-card";
            card.dataset.busca = `${titulo} ${autor}`.toLowerCase();

            const img = document.createElement("img");
            img.src = capa;
            img.alt = `Capa de ${titulo}`;

            img.onerror = () => {
                img.onerror = null;
                img.src = "assets/logoLontrino.png";
            };

            const tituloElemento = document.createElement("h2");
            tituloElemento.textContent = titulo;

            const autorElemento = document.createElement("p");
            autorElemento.className = "livro-autor";
            autorElemento.textContent = autor;

            card.append(img, tituloElemento, autorElemento);

            card.addEventListener("click", async () => {
                const elTitulo = document.getElementById("tituloSinopse");
                const elTexto = document.getElementById("textoSinopse");
                const elModal = document.getElementById("modalSinopseFundo");

                if (elTitulo) elTitulo.textContent = titulo;
                if (elTexto) elTexto.textContent = "Carregando sinopse...";
                if (elModal) elModal.hidden = false;

                try {
                    const resposta = await fetch(
                        `https://openlibrary.org${item.key}.json`
                    );

                    if (!resposta.ok) {
                        throw new Error("Sinopse indisponível");
                    }

                    const detalhes = await resposta.json();

                    const sinopse = typeof detalhes.description === "string"
                        ? detalhes.description
                        : detalhes.description?.value;

                    if (elTexto && elTitulo?.textContent === titulo) {
                        elTexto.textContent = sinopse || "Sinopse não disponível.";
                    }
                } catch {
                    if (elTexto && elTitulo?.textContent === titulo) {
                        elTexto.textContent = "Sinopse não disponível.";
                    }
                }
            });

            grade.appendChild(card);
        });

        const busca = document.getElementById("buscaLivros");

        if (busca) {
            busca.value = new URLSearchParams(location.search).get("busca") || busca.value;
            filtrarLivros(busca.value);
        }

    } catch (error) {
        console.error("Erro ao carregar livros:", error);

        grade.innerHTML = `
            <p class="estado-carregamento erro-api">
                Erro ao carregar livros da API externa.
            </p>
        `;
    }
}

function filtrarLivros(termo = "") {
    const grade = document.getElementById("gradeLivros");

    if (!grade) return;

    const q = termo.toLocaleLowerCase("pt-BR");

    grade.querySelectorAll(".livro-card").forEach(card => {
        card.hidden = !card.dataset.busca.includes(q);
    });
}

const produtosLoja = [
    {
        id: 1001,
        nome: "Marcador de Páginas Lontrinos",
        categoria: "Papelaria",
        descricao: "Um marcador exclusivo para acompanhar suas aventuras literárias e guardar o lugar da sua próxima história.",
        preco: 12.90,
        estoque: 50,
        imagem: "assets/marcador.png"
    },
    {
        id: 1002,
        nome: "Almofada Lontrinos",
        categoria: "Decoração",
        descricao: "Conforto e aconchego para deixar seu cantinho de leitura ainda mais especial.",
        preco: 49.90,
        estoque: 30,
        imagem: "assets/almofada.png"
    },
    {
        id: 1003,
        nome: "Moletom Lontrinos",
        categoria: "Vestuário",
        descricao: "Um moletom exclusivo para aproveitar os dias frios na companhia de um bom livro.",
        preco: 119.90,
        estoque: 20,
        imagem: "assets/moletom.png"
    },
    {
        id: 1004,
        nome: "Caneca Lontrinos",
        categoria: "Acessórios",
        descricao: "A companhia perfeita para um café quentinho e uma boa história.",
        preco: 39.90,
        estoque: 30,
        imagem: "assets/caneca.png"
    }
];

function carregarProdutosFrontend() {
    const grade = document.getElementById("gridProdutos");

    if (!grade) return;

    grade.replaceChildren();

    produtosLoja.forEach(produto => {
        const card = document.createElement("article");

        card.className = "produto-card";
        card.dataset.cat = produto.categoria;
        card.dataset.nome = produto.nome;

        const area = document.createElement("div");
        area.className = "produto-img";

        const img = document.createElement("img");
        img.src = produto.imagem;
        img.alt = produto.nome;

        img.onerror = () => {
            img.onerror = null;
            img.src = "assets/logoLontrino.png";
        };

        area.appendChild(img);

        const info = document.createElement("div");
        info.className = "produto-info";

        const cat = document.createElement("span");
        cat.className = "categoria";
        cat.textContent = produto.categoria;

        const nome = document.createElement("h3");
        nome.textContent = produto.nome;

        const desc = document.createElement("p");
        desc.textContent = produto.descricao;

        const preco = document.createElement("p");
        preco.className = "preco";
        preco.textContent = formatarPreco(produto.preco);

        const acoes = document.createElement("div");
        acoes.className = "produto-acoes";

        const carrinho = document.createElement("button");
        carrinho.className = "btn-carrinho";
        carrinho.type = "button";
        carrinho.textContent = "Adicionar ao carrinho";
        carrinho.disabled = produto.estoque <= 0;

        carrinho.addEventListener("click", () => {
            const items = lerListaLocal("lontrinosCarrinho");

            const existente = items.find(item =>
                item.id === produto.id || item.nome === produto.nome
            );

            if (existente) {
                existente.quantidade = (existente.quantidade || 1) + 1;
            } else {
                items.push({
                    id: produto.id,
                    nome: produto.nome,
                    preco: formatarPreco(produto.preco),
                    imagem: produto.imagem,
                    quantidade: 1,
                    tipo: "Carrinho"
                });
            }

            localStorage.setItem(
                "lontrinosCarrinho",
                JSON.stringify(items)
            );

            alert("Produto adicionado ao carrinho!");
        });

        const favorito = document.createElement("button");

        favorito.className = "btn-favorito";
        favorito.type = "button";
        favorito.textContent = "♡";
        favorito.setAttribute("aria-label", "Favoritar produto");

        const favoritos = lerListaLocal("lontrinosFavoritos");

        if (favoritos.some(item =>
            item.id === produto.id || item.nome === produto.nome
        )) {
            favorito.textContent = "♥";
            favorito.classList.add("favoritado");
        }

        favorito.addEventListener("click", () => {
            const lista = lerListaLocal("lontrinosFavoritos");

            const indice = lista.findIndex(item =>
                item.id === produto.id || item.nome === produto.nome
            );

            if (indice >= 0) {
                lista.splice(indice, 1);

                favorito.textContent = "♡";
                favorito.classList.remove("favoritado");
            } else {
                lista.push({
                    id: produto.id,
                    nome: produto.nome,
                    preco: formatarPreco(produto.preco),
                    imagem: produto.imagem,
                    tipo: "Favorito"
                });

                favorito.textContent = "♥";
                favorito.classList.add("favoritado");
            }

            localStorage.setItem(
                "lontrinosFavoritos",
                JSON.stringify(lista)
            );
        });

        acoes.append(carrinho, favorito);
        info.append(cat, nome, desc, preco, acoes);
        card.append(area, info);

        grade.appendChild(card);
    });

    atualizarContadorProdutos();

    const busca = document.getElementById("buscaProdutos");

    if (busca) {
        busca.value = new URLSearchParams(location.search).get("busca") || busca.value;
        filtrarProdutosFrontend(busca.value);
    }
}

function atualizarContadorProdutos() {
    const contador = document.querySelector(".qtd-produtos");

    const cards = [
        ...document.querySelectorAll("#gridProdutos .produto-card")
    ].filter(card => !card.hidden);

    if (contador) {
        contador.textContent = `${cards.length} produto${cards.length === 1 ? "" : "s"}`;
    }
}

function filtrarProdutosFrontend(termo = "") {
    const q = termo.toLocaleLowerCase("pt-BR");

    document.querySelectorAll("#gridProdutos .produto-card").forEach(card => {
        card.hidden = !card.textContent.toLocaleLowerCase("pt-BR").includes(q);
    });

    atualizarContadorProdutos();
}

document.addEventListener("DOMContentLoaded", () => {
    if (document.getElementById("gradeLivros")) {
        carregarLivrosFrontend();
    }

    if (document.getElementById("gridProdutos")) {
        carregarProdutosFrontend();
    }

    document.getElementById("buscaLivros")?.addEventListener("input", event => {
        filtrarLivros(event.target.value);
    });

    document.getElementById("buscaProdutos")?.addEventListener("input", event => {
        filtrarProdutosFrontend(event.target.value);
    });

    const path = location.pathname.toLowerCase();
    const usuario = getUsuario();

    if (path.endsWith("/clube.html") && (!usuario || !usuario.id)) {
        alert("Você precisa fazer login para acessar o Clube.");
        window.location.href = "login.html";
    }
});

document.getElementById("cadastro-form")?.addEventListener("submit", async event => {
    event.preventDefault();

    const nome = document.getElementById("nome").value.trim();
    const apelido = document.getElementById("apelido").value.trim().toLowerCase();
    const cpf = document.getElementById("cpf").value.replace(/\D/g, "");
    const email = document.getElementById("email").value.trim();
    const senha = document.getElementById("senha").value;
    const confirmar = document.getElementById("confirmar-senha").value;

    if (senha !== confirmar) {
        return alert("As senhas não coincidem.");
    }

    const botao = event.target.querySelector('[type="submit"]');
    botao.disabled = true;

    try {
        await api("/api/leitores/cadastrar", {
            method: "POST",
            body: JSON.stringify({
                nome,
                apelido,
                cpf,
                email,
                senha
            })
        });

        alert("Cadastro realizado com sucesso!");

        location.href = "login.html";

    } catch (erro) {
        alert(erro.message);
    } finally {
        botao.disabled = false;
    }
});

document.getElementById("loginForm")?.addEventListener("submit", async event => {
    event.preventDefault();

    const email = document.getElementById("email").value.trim();
    const senha = document.getElementById("senha").value;

    const botao = event.target.querySelector('[type="submit"]');
    botao.disabled = true;

    try {
        const data = await api("/api/leitores/login", {
            method: "POST",
            body: JSON.stringify({
                email,
                senha
            })
        });

        if (!data.usuario?.id || !data.token) {
            throw new Error("O servidor não retornou os dados da conta.");
        }

        localStorage.setItem(
            "usuarioLogado",
            JSON.stringify(data.usuario)
        );

        localStorage.setItem("tokenLontrinos", data.token);

        location.href = "clube.html";

    } catch (erro) {
        alert(erro.message);
    } finally {
        botao.disabled = false;
    }
});

const livrosDestaque = {
    "A Invisível Vida de Addie Larue": [
        "A Invisível Vida de Addie LaRue",
        "V. E. Schwab",
        "Fantasia e romance",
        2020,
        "Em 1714, uma jovem francesa faz um pacto para viver eternamente, mas é condenada a ser esquecida por todos. Após três séculos, encontra alguém que se lembra de seu nome."
    ],

    "A Hora da Estrela": [
        "A Hora da Estrela",
        "Clarice Lispector",
        "Romance brasileiro",
        1977,
        "Macabéa, jovem nordestina que vive no Rio de Janeiro, enfrenta a pobreza e a invisibilidade social. Sua história, narrada por Rodrigo S. M., reflete sobre identidade, solidão e desigualdade."
    ],

    "Memórias de Brás Cubas": [
        "Memórias Póstumas de Brás Cubas",
        "Machado de Assis",
        "Romance realista e sátira",
        1881,
        "Depois de morrer, Brás Cubas narra seus amores, ambições e fracassos com ironia, expondo as contradições da sociedade brasileira do século XIX."
    ],

    "A Metamorfose": [
        "A Metamorfose",
        "Franz Kafka",
        "Ficção fantástica",
        1915,
        "Gregor Samsa desperta transformado em uma criatura semelhante a um inseto. Sua nova condição altera a convivência familiar e revela questões de isolamento e alienação."
    ],

    "Relatos de um Gato Viajante": [
        "Relatos de um Gato Viajante",
        "Hiro Arikawa",
        "Ficção contemporânea",
        2012,
        "Nana viaja pelo Japão com seu tutor, Satoru, reencontrando pessoas importantes do passado dele. A jornada revela o significado da amizade, do afeto e das memórias."
    ]
};

document.addEventListener("DOMContentLoaded", () => {
    const modal = document.getElementById("modalLivro");

    if (!modal) return;

    document.querySelectorAll(".btn-ver-mais").forEach(botao => {
        botao.addEventListener("click", () => {
            const livro = livrosDestaque[botao.dataset.livro];

            if (!livro) return;

            const capa = botao.closest(".card").querySelector("img");

            document.getElementById("capaLivro").src = capa.src;
            document.getElementById("capaLivro").alt = livro[0];
            document.getElementById("tituloLivro").textContent = livro[0];
            document.getElementById("autorLivro").textContent = livro[1];
            document.getElementById("generoLivro").textContent = "Gênero: " + livro[2];
            document.getElementById("anoLivro").textContent = "Publicação: " + livro[3];
            document.getElementById("sinopseLivro").textContent = livro[4];

            modal.showModal();
        });
    });

    document.getElementById("fecharLivro")?.addEventListener("click", () => {
        modal.close();
    });

    modal.addEventListener("click", event => {
        if (event.target === modal) {
            modal.close();
        }
    });
});

function normalizarLivro(item) {
    const id = item.cover_i || item.cover_id;

    return {
        chave: item.key,
        titulo: item.title || "Título não informado",
        autor: item.author_name?.join(", ") ||
            item.authors?.map(a => a.name).join(", ") ||
            "Autor não informado",
        ano: item.first_publish_year || "",
        capa: id
            ? `https://covers.openlibrary.org/b/id/${id}-M.jpg`
            : "assets/logoLontrino.png"
    };
}

document.addEventListener("DOMContentLoaded", () => {
    document.querySelectorAll(".periodo-btn").forEach(btn => {
        btn.addEventListener("click", () => {
            document.querySelectorAll(".periodo-btn").forEach(b => {
                b.classList.toggle("ativo", b === btn);
            });

            const meses = btn.dataset.periodo === "anual"
                ? 12
                : btn.dataset.periodo === "semestral"
                    ? 6
                    : 1;

            const desconto = meses === 12
                ? 0.14
                : meses === 6
                    ? 0.07
                    : 0;

            document.querySelectorAll(".card-plano[data-mensal]").forEach(card => {
                const valor = Math.round(
                    Number(card.dataset.mensal) * (1 - desconto) * 100
                ) / 100;

                card.querySelector(".valor").textContent = valor
                    .toFixed(2)
                    .replace(".", ",");

                const total = card.querySelector(".preco-total-detalhe");

                if (total) {
                    total.textContent = meses > 1
                        ? `${formatarPreco(valor * meses)} no período`
                        : "";
                }
            });
        });
    });
});