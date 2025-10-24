/**
 * SISTEMA FHEMIG - SCRIPT PRINCIPAL
 * Script completo com alertas, máscaras e validações
 */

// ============================================================================
// SISTEMA DE ALERTAS TEMPORÁRIOS
// ============================================================================

let alertCounter = 0;
const alertTimers = new Map();

/**
 * Remove alerta com animação
 */
function dismissAlert(alertElement) {
    if (!alertElement || !alertElement.parentNode) return;

    // Limpar timer se existir
    if (alertTimers.has(alertElement)) {
        clearTimeout(alertTimers.get(alertElement));
        alertTimers.delete(alertElement);
    }

    // Evitar múltiplas chamadas
    if (alertElement.classList.contains('alert-dismissing')) return;

    // Iniciar animação de saída
    alertElement.classList.remove('show');
    alertElement.classList.add('alert-dismissing');

    // Remover elemento após animação
    setTimeout(() => {
        if (alertElement.parentNode) {
            alertElement.remove();
        }
    }, 300);
}

/**
 * Mostra alerta temporário no canto superior direito
 */
window.showTemporaryAlert = function(message, type = 'info', timeout = 5000) {
    alertCounter++;
    const alertId = 'alert-' + alertCounter;

    // Buscar ou criar container
    let container = document.getElementById('alert-container');
    if (!container) {
        container = document.createElement('div');
        container.id = 'alert-container';
        container.style.cssText = 'position:fixed;top:20px;right:20px;z-index:9999;pointer-events:none;';
        document.body.appendChild(container);
    }

    // Mapear tipos Bootstrap
    const typeMap = {
        'success': 'success',
        'error': 'danger',
        'danger': 'danger',
        'warning': 'warning',
        'info': 'info'
    };
    const bootstrapType = typeMap[type] || 'info';

    // Criar alerta
    const alertDiv = document.createElement('div');
    alertDiv.id = alertId;
    alertDiv.className = `alert alert-${bootstrapType} alert-dismissible custom-alert`;
    alertDiv.style.cssText = 'min-width:300px;max-width:400px;margin-bottom:10px;pointer-events:auto;opacity:0;transform:translateX(400px);transition:all 0.3s ease-out;';
    alertDiv.setAttribute('role', 'alert');
    alertDiv.innerHTML = `
        <div class="d-flex justify-content-between align-items-center">
            <span><strong>${message}</strong></span>
            <button type="button" class="btn-close ms-3" aria-label="Close"></button>
        </div>
    `;

    // Adicionar ao container
    container.appendChild(alertDiv);

    // Botão fechar manual
    const closeButton = alertDiv.querySelector('.btn-close');
    closeButton.addEventListener('click', function() {
        dismissAlert(alertDiv);
    });

    // Forçar reflow e mostrar
    void alertDiv.offsetHeight;
    setTimeout(() => {
        alertDiv.style.opacity = '1';
        alertDiv.style.transform = 'translateX(0)';
    }, 10);

    // Timer de auto-remoção
    const timerId = setTimeout(() => {
        dismissAlert(alertDiv);
    }, timeout);

    alertTimers.set(alertDiv, timerId);

    return alertDiv;
}

// Atalhos para tipos de alerta
window.showSuccess = function(message) {
    return showTemporaryAlert(message, 'success', 5000);
}

window.showError = function(message) {
    return showTemporaryAlert(message, 'danger', 6000);
}

window.showWarning = function(message) {
    return showTemporaryAlert(message, 'warning', 5000);
}

window.showInfo = function(message) {
    return showTemporaryAlert(message, 'info', 5000);
}

// ============================================================================
// MÁSCARAS DE CAMPO
// ============================================================================

/**
 * Formata endereço IP (xxx.xxx.xxx.xxx)
 */
function formatarIP(value) {
    if (!value) return '';

    // Remove tudo que não for número ou ponto
    value = value.replace(/[^0-9.]/g, '');

    // Divide em partes pelos pontos
    let parts = value.split('.');

    // Limita cada parte a 3 dígitos e valor máximo 255
    for (let i = 0; i < parts.length; i++) {
        if (parts[i].length > 3) {
            parts[i] = parts[i].substring(0, 3);
        }
        // Limitar a 255
        if (parseInt(parts[i]) > 255) {
            parts[i] = '255';
        }
    }

    // Remove partes extras (máximo 4 partes)
    if (parts.length > 4) {
        parts = parts.slice(0, 4);
    }

    return parts.join('.');
}

/**
 * Aplica máscara de IP em um input
 */
window.aplicarMascaraIP = function(inputElement) {
    if (!inputElement) return;

    inputElement.addEventListener('input', function() {
        const cursorPos = this.selectionStart;
        const oldValue = this.value;
        this.value = formatarIP(this.value);

        // Manter cursor na posição correta
        if (oldValue.length < this.value.length) {
            this.setSelectionRange(cursorPos + 1, cursorPos + 1);
        } else {
            this.setSelectionRange(cursorPos, cursorPos);
        }
    });

    inputElement.addEventListener('blur', function() {
        this.value = formatarIP(this.value);
    });
}

/**
 * Máscara para patrimônio (8 dígitos)
 */
function mascaraPatrimonio(input) {
    input.addEventListener('input', function() {
        this.value = this.value.replace(/\D/g, '').slice(0, 8);
    });
}

/**
 * Máscara para MASP (8 dígitos)
 */
function mascaraMASP(input) {
    input.addEventListener('input', function() {
        this.value = this.value.replace(/\D/g, '').slice(0, 8);
    });
}

/**
 * Máscara para telefone ((XX) XXXXX-XXXX)
 */
function mascaraTelefone(input) {
    input.addEventListener('input', function() {
        let value = this.value.replace(/\D/g, '');

        if (value.length <= 11) {
            value = value.replace(/^(\d{2})(\d)/g, '($1) $2');
            value = value.replace(/(\d)(\d{4})$/, '$1-$2');
        }

        this.value = value;
    });
}

/**
 * Máscara para CEP (XXXXX-XXX)
 */
function mascaraCEP(input) {
    input.addEventListener('input', function() {
        let value = this.value.replace(/\D/g, '');

        if (value.length <= 8) {
            value = value.replace(/^(\d{5})(\d)/, '$1-$2');
        }

        this.value = value;
    });
}

/**
 * Máscara para CPF (XXX.XXX.XXX-XX)
 */
function mascaraCPF(input) {
    input.addEventListener('input', function() {
        let value = this.value.replace(/\D/g, '');

        if (value.length <= 11) {
            value = value.replace(/(\d{3})(\d)/, '$1.$2');
            value = value.replace(/(\d{3})(\d)/, '$1.$2');
            value = value.replace(/(\d{3})(\d{1,2})$/, '$1-$2');
        }

        this.value = value;
    });
}

// ============================================================================
// CONVERSÃO AUTOMÁTICA PARA MAIÚSCULAS
// ============================================================================

/**
 * Aplica conversão para maiúsculas em campos específicos
 */
function aplicarUppercase() {
    // Seletores de campos que devem ser maiúsculos
    const selectors = [
        'input.uppercase',
        'textarea.uppercase',
        'input[name*="name"]',
        'input[name*="nome"]',
        'input[name*="description"]',
        'input[name*="descricao"]',
        'input[name*="observation"]',
        'input[name*="observacoes"]',
        'input[name*="sender"]',
        'input[name*="receiver"]',
        'input[name*="sector"]',
        'input[name*="setor"]',
        'input[name*="location"]',
        'input[name*="marca"]',
        'input[name*="modelo"]',
        'textarea'
    ];

    // Excluir campos que não devem ser maiúsculos
    const excludeSelectors = [
        '[type="email"]',
        '[type="password"]',
        '[name*="email"]',
        '.no-uppercase'
    ];

    const excludeSelector = excludeSelectors.join(',');

    selectors.forEach(selector => {
        const inputs = document.querySelectorAll(selector);
        inputs.forEach(input => {
            // Verificar se não está na lista de exclusão
            if (!input.matches(excludeSelector)) {
                input.addEventListener('input', function() {
                    const start = this.selectionStart;
                    const end = this.selectionEnd;
                    this.value = this.value.toUpperCase();
                    this.setSelectionRange(start, end);
                });

                input.addEventListener('blur', function() {
                    this.value = this.value.toUpperCase();
                });
            }
        });
    });
}

// ============================================================================
// VALIDAÇÕES DE FORMULÁRIO
// ============================================================================

/**
 * Valida email
 */
window.validateEmail = function(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!re.test(email)) {
        showError('Por favor, insira um email válido.');
        return false;
    }
    return true;
}

/**
 * Valida CPF
 */
window.validateCPF = function(cpf) {
    cpf = cpf.replace(/\D/g, '');

    if (cpf.length !== 11) {
        showError('CPF deve ter 11 dígitos.');
        return false;
    }

    if (/^(\d)\1{10}$/.test(cpf)) {
        showError('CPF inválido.');
        return false;
    }

    return true;
}

/**
 * Valida confirmação de senha
 */
function validarSenhas(formElement) {
    const password = formElement.querySelector('input[name="password"]');
    const confirmPassword = formElement.querySelector('input[name="confirm_password"]');
    const newPassword = formElement.querySelector('input[name="new_password"]');
    const confirmNewPassword = formElement.querySelector('input[name="confirm_new_password"]');

    if (password && confirmPassword && password.value !== confirmPassword.value) {
        showError('As senhas não coincidem!');
        confirmPassword.focus();
        return false;
    }

    if (newPassword && confirmNewPassword && newPassword.value !== confirmNewPassword.value) {
        showError('As novas senhas não coincidem!');
        confirmNewPassword.focus();
        return false;
    }

    return true;
}

// ============================================================================
// CONVERSÃO DE FLASH MESSAGES PARA ALERTAS TEMPORÁRIOS
// ============================================================================

/**
 * Converte flash messages do Flask em alertas temporários
 */
function converterFlashMessages() {
    const flashAlerts = document.querySelectorAll('.alert:not(.custom-alert)');

    flashAlerts.forEach(alert => {
        // Extrair tipo e mensagem
        let type = 'info';
        if (alert.classList.contains('alert-success')) type = 'success';
        else if (alert.classList.contains('alert-danger')) type = 'danger';
        else if (alert.classList.contains('alert-warning')) type = 'warning';
        else if (alert.classList.contains('alert-info')) type = 'info';

        const message = alert.textContent.trim();

        // Remover alerta original
        alert.remove();

        // Criar alerta temporário
        setTimeout(() => {
            showTemporaryAlert(message, type);
        }, 100);
    });
}

// ============================================================================
// UTILITÁRIOS
// ============================================================================

/**
 * Formata data para padrão brasileiro
 */
window.formatDate = function(date) {
    return new Date(date).toLocaleDateString('pt-BR', {
        day: '2-digit',
        month: '2-digit',
        year: 'numeric'
    });
}

/**
 * Formata hora para padrão brasileiro
 */
window.formatTime = function(date) {
    return new Date(date).toLocaleTimeString('pt-BR', {
        hour: '2-digit',
        minute: '2-digit'
    });
}

/**
 * Confirmação de exclusão
 */
window.confirmarExclusao = function(mensagem = 'Tem certeza que deseja excluir este item?') {
    return confirm(mensagem);
}

// ============================================================================
// INICIALIZAÇÃO
// ============================================================================

document.addEventListener('DOMContentLoaded', function() {
    console.log('✓ Sistema FHEMIG carregado');

    // Converter flash messages em alertas temporários
    converterFlashMessages();

    // Aplicar maiúsculas automaticamente
    aplicarUppercase();

    // Aplicar máscaras de IP
    const ipInputs = document.querySelectorAll('input[name*="ip"], input.ip-field, #test-ip');
    ipInputs.forEach(input => aplicarMascaraIP(input));

    // Aplicar máscaras de patrimônio
    const patrimonioInputs = document.querySelectorAll('input[name*="patrimony"], .patrimony');
    patrimonioInputs.forEach(input => mascaraPatrimonio(input));

    // Aplicar máscaras de MASP
    const maspInputs = document.querySelectorAll('input[name="masp"], .masp');
    maspInputs.forEach(input => mascaraMASP(input));

    // Aplicar máscaras de telefone
    const telefoneInputs = document.querySelectorAll('input[name*="telefone"], input[name*="phone"], .telefone');
    telefoneInputs.forEach(input => mascaraTelefone(input));

    // Aplicar máscaras de CEP
    const cepInputs = document.querySelectorAll('input[name*="cep"], .cep');
    cepInputs.forEach(input => mascaraCEP(input));

    // Aplicar máscaras de CPF
    const cpfInputs = document.querySelectorAll('input[name*="cpf"], .cpf');
    cpfInputs.forEach(input => mascaraCPF(input));

    // Validação de formulários
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            // Validar senhas
            if (!validarSenhas(this)) {
                e.preventDefault();
                return false;
            }

            // Garantir maiúsculas antes do envio
            const uppercaseFields = this.querySelectorAll('input:not([type="email"]):not([type="password"]), textarea');
            uppercaseFields.forEach(field => {
                if (!field.matches('[type="email"], [type="password"], .no-uppercase')) {
                    field.value = field.value.toUpperCase();
                }
            });
        });
    });

    // Confirmação para botões de exclusão
    const deleteButtons = document.querySelectorAll('button[type="submit"][formaction*="delete"], form[action*="delete"] button[type="submit"]');
    deleteButtons.forEach(button => {
        button.addEventListener('click', function(e) {
            if (!confirmarExclusao()) {
                e.preventDefault();
                return false;
            }
        });
    });

    // Observer para detectar novos elementos adicionados dinamicamente
    const observer = new MutationObserver(function(mutations) {
        mutations.forEach(function(mutation) {
            mutation.addedNodes.forEach(function(node) {
                if (node.nodeType === 1) { // Element node
                    // Reaplicar máscaras e maiúsculas em novos elementos
                    if (node.matches && node.matches('input, textarea')) {
                        aplicarUppercase();

                        if (node.matches('input[name*="ip"]')) {
                            aplicarMascaraIP(node);
                        }
                        if (node.matches('input[name*="patrimony"]')) {
                            mascaraPatrimonio(node);
                        }
                        if (node.matches('input[name="masp"]')) {
                            mascaraMASP(node);
                        }
                    }
                }
            });
        });
    });

    observer.observe(document.body, {
        childList: true,
        subtree: true
    });

    console.log('✓ Máscaras e validações aplicadas');
});

// ============================================================================
// SISTEMA DE NOTIFICAÇÃO DE PENDÊNCIAS
// ============================================================================

/**
 * Exibe notificação de pendências não regularizadas
 */
function mostrarAlertaPendencias() {
    // Buscar dados da sessão (injetados pelo Flask)
    const temPendencias = window.sessionStorage.getItem('mostrarAlertaPendencias');
    const quantidadePendencias = parseInt(window.sessionStorage.getItem('quantidadePendencias') || '0');

    // Se não há pendências ou o alerta já foi mostrado, não fazer nada
    if (temPendencias === 'false' || quantidadePendencias === 0) {
        return;
    }

    // Criar alerta especial para pendências
    setTimeout(() => {
        const alertDiv = document.createElement('div');
        alertDiv.className = 'pendencia-alert';
        alertDiv.innerHTML = `
            <div class="pendencia-alert-content">
                <div class="pendencia-alert-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="pendencia-alert-body">
                    <h5 class="pendencia-alert-title">
                        <i class="fas fa-clipboard-list"></i> Pendências Não Regularizadas
                    </h5>
                    <p class="pendencia-alert-text">
                        Você possui <strong>${quantidadePendencias}</strong> pendência(s) que precisam de atenção.
                    </p>
                    <small class="text-muted">
                        <i class="fas fa-info-circle"></i> Este alerta será exibido até que todas as pendências sejam regularizadas.
                    </small>
                </div>
                <div class="pendencia-alert-actions">
                    <a href="/pendencias_movimentacao" class="btn btn-warning btn-sm">
                        <i class="fas fa-eye"></i> Ver Pendências
                    </a>
                    <button type="button" class="btn btn-secondary btn-sm pendencia-close">
                        <i class="fas fa-times"></i> Fechar
                    </button>
                </div>
            </div>
        `;

        document.body.appendChild(alertDiv);

        // Animação de entrada
        setTimeout(() => {
            alertDiv.classList.add('show');
        }, 100);

        // Botão fechar
        const closeBtn = alertDiv.querySelector('.pendencia-close');
        closeBtn.addEventListener('click', function() {
            alertDiv.classList.remove('show');
            setTimeout(() => {
                alertDiv.remove();
            }, 300);

            // Não mostrar novamente por 1 hora
            window.sessionStorage.setItem('mostrarAlertaPendencias', 'false');
            setTimeout(() => {
                window.sessionStorage.removeItem('mostrarAlertaPendencias');
            }, 3600000); // 1 hora
        });

        console.log(`⚠️ Alerta de pendências: ${quantidadePendencias} pendências não regularizadas`);
    }, 1500); // Delay para não conflitar com outros alertas
}

/**
 * Atualiza contador de pendências no badge do menu - APENAS DO USUÁRIO LOGADO
 */
function atualizarContadorPendencias() {
    const pendenciasLink = document.querySelector('a[href*="pendencias_movimentacao"]');
    if (!pendenciasLink) return;

    // Buscar quantidade de pendências DO USUÁRIO LOGADO
    fetch('/api/pendencias/count')
        .then(response => response.json())
        .then(data => {
            if (!data.success) {
                console.error('Erro ao buscar pendências:', data.error);
                return;
            }

            const total = data.total || 0;
            const pendentes = data.pendentes || 0;
            const regularizadas = data.regularizadas || 0;

            // Atualizar badge no menu
            let badge = pendenciasLink.querySelector('.badge');
            if (pendentes > 0) {
                if (!badge) {
                    badge = document.createElement('span');
                    badge.className = 'position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger';
                    badge.innerHTML = `${pendentes}<span class="visually-hidden">pendências não regularizadas</span>`;
                    pendenciasLink.style.position = 'relative';
                    pendenciasLink.appendChild(badge);
                } else {
                    badge.textContent = pendentes;
                }
            } else if (badge) {
                badge.remove();
            }

            // Armazenar na sessão APENAS SE O USUÁRIO TIVER PENDÊNCIAS
            window.sessionStorage.setItem('quantidadePendencias', pendentes.toString());
            if (pendentes > 0) {
                window.sessionStorage.setItem('mostrarAlertaPendencias', 'true');
            } else {
                window.sessionStorage.setItem('mostrarAlertaPendencias', 'false');
            }

            console.log(`📊 Pendências do usuário: ${total} total | ${pendentes} pendentes | ${regularizadas} regularizadas`);
        })
        .catch(error => {
            console.error('Erro ao buscar pendências:', error);
        });
}

// ============================================================================
// EVENTOS GLOBAIS DE LOGIN/LOGOUT
// ============================================================================

// Interceptar submissão do formulário de login
document.addEventListener('DOMContentLoaded', function() {
    const loginForm = document.querySelector('form[action*="login"]');
    if (loginForm) {
        loginForm.addEventListener('submit', function() {
            // Flash messages do Flask serão convertidos automaticamente
            console.log('Tentativa de login...');
        });
    }

    // Desabilitar o modal antigo de pendências do Bootstrap
    const modalAntigo = document.getElementById('alertModal');
    if (modalAntigo) {
        // Remover completamente o modal antigo
        modalAntigo.remove();
    }

    // Atualizar contador de pendências
    atualizarContadorPendencias();

    // Mostrar alerta de pendências se necessário (apenas o modal bonito)
    mostrarAlertaPendencias();

    // Atualizar contador a cada 5 minutos
    setInterval(atualizarContadorPendencias, 300000);
});

// ============================================================================
// CSS ADICIONAL PARA ALERTAS E PENDÊNCIAS (injetar no head)
// ============================================================================

const style = document.createElement('style');
style.textContent = `
    .custom-alert {
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        border-left: 4px solid currentColor;
    }

    .custom-alert.alert-dismissing {
        opacity: 0 !important;
        transform: translateX(400px) !important;
        transition: all 0.3s ease-in !important;
    }

    .custom-alert .btn-close {
        padding: 0.5rem;
    }

    /* Estilos para alerta de pendências */
    .pendencia-alert {
        position: fixed;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%) scale(0.8);
        z-index: 10000;
        opacity: 0;
        transition: all 0.3s ease-out;
        max-width: 500px;
        width: 90%;
    }

    .pendencia-alert.show {
        opacity: 1;
        transform: translate(-50%, -50%) scale(1);
    }

    .pendencia-alert-content {
        background: linear-gradient(135deg, #fff3cd 0%, #fff8e1 100%);
        border: 2px solid #ffc107;
        border-radius: 15px;
        padding: 25px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.3);
        position: relative;
        overflow: hidden;
    }

    .pendencia-alert-content::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 5px;
        background: linear-gradient(90deg, #ff6b6b, #ffc107, #ff6b6b);
        background-size: 200% 100%;
        animation: gradientMove 3s ease infinite;
    }

    @keyframes gradientMove {
        0%, 100% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
    }

    .pendencia-alert-icon {
        text-align: center;
        margin-bottom: 15px;
    }

    .pendencia-alert-icon i {
        font-size: 48px;
        color: #ff6b6b;
        animation: pulse 2s ease-in-out infinite;
    }

    @keyframes pulse {
        0%, 100% { transform: scale(1); opacity: 1; }
        50% { transform: scale(1.1); opacity: 0.8; }
    }

    .pendencia-alert-body {
        text-align: center;
        margin-bottom: 20px;
    }

    .pendencia-alert-title {
        color: #856404;
        font-weight: bold;
        margin-bottom: 10px;
        font-size: 1.2rem;
    }

    .pendencia-alert-text {
        color: #664d03;
        font-size: 1rem;
        margin-bottom: 10px;
    }

    .pendencia-alert-text strong {
        color: #dc3545;
        font-size: 1.3rem;
        font-weight: bold;
    }

    .pendencia-alert-actions {
        display: flex;
        gap: 10px;
        justify-content: center;
        margin-top: 15px;
    }

    .pendencia-alert-actions .btn {
        flex: 1;
        font-weight: bold;
        transition: all 0.2s;
    }

    .pendencia-alert-actions .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    /* Backdrop escuro */
    .pendencia-alert::after {
        content: '';
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: rgba(0,0,0,0.5);
        z-index: -1;
        backdrop-filter: blur(3px);
    }

    /* Badge de pendências no menu */
    .navbar-nav .nav-link .badge {
        animation: badgePulse 2s ease-in-out infinite;
    }

    @keyframes badgePulse {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.15); }
    }
`;
document.head.appendChild(style);

console.log('✓ Sistema de alertas FHEMIG inicializado');