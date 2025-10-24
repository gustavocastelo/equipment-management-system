<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Gerenciamento - Script Completo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
        h1 {
            color: #2c3e50;
            margin-bottom: 30px;
            text-align: center;
        }
        .card {
            margin-bottom: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .card-header {
            background-color: #2c3e50;
            color: white;
            font-weight: bold;
        }
        .demo-section {
            margin-bottom: 40px;
        }
        .btn-group {
            margin-bottom: 15px;
        }
        .alert-fixed {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1050;
            min-width: 300px;
            animation: slideIn 0.3s ease-out;
        }
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(100%);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }
        @keyframes slideOut {
            from {
                opacity: 1;
                transform: translateX(0);
            }
            to {
                opacity: 0;
                transform: translateX(100%);
            }
        }
        .alert-dismissing {
            animation: slideOut 0.3s ease-in;
        }
        .ip-link {
            color: #0d6efd;
            text-decoration: none;
        }
        .ip-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1><i class="fas fa-code"></i> Script.js Corrigido - Alertas e Máscara IP</h1>

        <div class="card demo-section">
            <div class="card-header">Testar Alertas Temporários</div>
            <div class="card-body">
                <div class="btn-group d-flex flex-wrap">
                    <button class="btn btn-success m-1" onclick="showSuccess('Operação realizada com sucesso!')">Sucesso</button>
                    <button class="btn btn-danger m-1" onclick="showError('Erro ao processar a solicitação!')">Erro</button>
                    <button class="btn btn-warning m-1" onclick="showWarning('Atenção: dados incompletos!')">Aviso</button>
                    <button class="btn btn-info m-1" onclick="showInfo('Nova atualização disponível!')">Informação</button>
                    <button class="btn btn-success m-1" onclick="showSuccess('Logout realizado com sucesso!')">Testar Logout</button>
                </div>
                <p><strong>Agora os alertas desaparecem automaticamente em 5 segundos!</strong></p>
            </div>
        </div>

        <div class="card demo-section">
            <div class="card-header">Testar Máscaras de Campo</div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <div class="mb-3">
                            <label class="form-label">Campo IP (com máscara corrigida)</label>
                            <input type="text" class="form-control" id="test-ip" placeholder="Ex: 192.168.1.100">
                            <small class="form-text text-muted">Digite números e pontos naturalmente</small>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="mb-3">
                            <label class="form-label">Campo Patrimônio (apenas números)</label>
                            <input type="text" class="form-control patrimony" placeholder="Apenas 8 dígitos">
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6">
                        <div class="mb-3">
                            <label class="form-label">Campo MASP (apenas números)</label>
                            <input type="text" class="form-control masp" placeholder="Apenas 8 dígitos">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="mb-3">
                            <label class="form-label">Campo Maiúsculas</label>
                            <input type="text" class="form-control uppercase" placeholder="Texto em maiúsculas">
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="card demo-section">
            <div class="card-header">Simulação de Lista de Impressoras</div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>IP (com link)</th>
                                <th>Marca/Modelo</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td><a href="http://192.168.1.100" target="_blank" class="ip-link">192.168.1.100</a></td>
                                <td>HP LaserJet Pro</td>
                                <td><span class="badge bg-success">Ativa</span></td>
                            </tr>
                            <tr>
                                <td><a href="http://192.168.1.101" target="_blank" class="ip-link">192.168.1.101</a></td>
                                <td>Epson L3150</td>
                                <td><span class="badge bg-warning">Manutenção</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Verificar pendências de garantias ao carregar a página
        document.addEventListener('DOMContentLoaded', function() {
            if (document.getElementById('garantiasTable')) {
                verificarPendenciasGarantias();
            }
        });

        // script.js completo com todas as correções
        document.addEventListener('DOMContentLoaded', function() {
            // Máscara para campos de patrimônio
            const patrimonyInputs = document.querySelectorAll('.patrimony');
            patrimonyInputs.forEach(input => {
                input.addEventListener('input', function() {
                    this.value = this.value.replace(/\D/g, '').slice(0, 8);
                });
            });

            // Aplicar a formatação de IP a todos os campos relevantes
            document.addEventListener('DOMContentLoaded', function() {
                const ipInputs = document.querySelectorAll('input.ip-field');
                ipInputs.forEach(input => {
                    input.addEventListener('input', function() {
                         this.value = formatarIP(this.value);
                    });

                    input.addEventListener('blur', function() {
                         this.value = formatarIP(this.value);
                    });
                });
            });

            // Converter para maiúsculas - REFORÇADO
            const uppercaseInputs = document.querySelectorAll('.uppercase');
            uppercaseInputs.forEach(input => {
                // Evento input
                input.addEventListener('input', function() {
                    this.value = this.value.toUpperCase();
                });

                // Evento blur (quando sai do campo)
                input.addEventListener('blur', function() {
                    this.value = this.value.toUpperCase();
                });
            });

            // Máscara para MASP (8 dígitos)
            const maspInputs = document.querySelectorAll('.masp');
            maspInputs.forEach(input => {
                input.addEventListener('input', function() {
                    this.value = this.value.replace(/\D/g, '').slice(0, 8);
                });
            });

            // Aplicar máscara para campos IP com o atributo name="ip"
            const ipInputs = document.querySelectorAll('input[name="ip"]');
            ipInputs.forEach(input => {
                aplicarMascaraIP(input);
            });

            // Aplicar também ao campo de teste com o id="test-ip"
            const testIpInput = document.getElementById('test-ip');
            if (testIpInput) {
                aplicarMascaraIP(testIpInput);
            }

            // Validação de confirmação de senha
            const forms = document.querySelectorAll('form');
            forms.forEach(form => {
                form.addEventListener('submit', function(e) {
                    const password = this.querySelector('input[name="password"]');
                    const confirmPassword = this.querySelector('input[name="confirm_password"]');
                    const newPassword = this.querySelector('input[name="new_password"]');
                    const confirmNewPassword = this.querySelector('input[name="confirm_new_password"]');

                    let passwordsMatch = true;

                    if (password && confirmPassword && password.value !== confirmPassword.value) {
                        showTemporaryAlert('As senhas não coincidem!', 'danger');
                        confirmPassword.focus();
                        passwordsMatch = false;
                    }

                    if (newPassword && confirmNewPassword && newPassword.value !== confirmNewPassword.value) {
                        showTemporaryAlert('As novas senhas não coincidem!', 'danger');
                        confirmNewPassword.focus();
                        passwordsMatch = false;
                    }

                    if (!passwordsMatch) {
                        e.preventDefault();
                    }

                    // Garantir caixa alta antes do envio
                    const uppercaseFields = this.querySelectorAll('.uppercase');
                    uppercaseFields.forEach(field => {
                        field.value = field.value.toUpperCase();
                    });
                });
            });

            // Configuração de mensagens em português do Brasil para componentes Bootstrap
            if (typeof bootstrap !== 'undefined') {
                // Configurar mensagens padrão para tooltips e popovers
                bootstrap.Tooltip.Default.allowList.button = ['type', 'class'];
                bootstrap.Popover.Default.allowList.button = ['type', 'class'];

                // Mensagens para validação de formulários (se usar validação nativa)
                if (document.querySelector('form[novalidate]')) {
                    document.addEventListener('invalid', (function () {
                        return function (e) {
                            e.preventDefault();

                            const input = e.target;
                            let message = '';

                            if (input.validity.valueMissing) {
                                message = 'Este campo é obrigatório.';
                            } else if (input.validity.typeMismatch) {
                                if (input.type === 'email') {
                                    message = 'Por favor, insira um email válido.';
                                } else if (input.type === 'url') {
                                    message = 'Por favor, insira uma URL válida.';
                                }
                            } else if (input.validity.patternMismatch) {
                                message = 'O formato inserido não é válido.';
                            } else if (input.validity.tooLong) {
                                message = 'O texto é muito longo.';
                            } else if (input.validity.tooShort) {
                                message = 'O texto é muito curto.';
                            } else if (input.validity.rangeUnderflow) {
                                message = 'O valor é muito baixo.';
                            } else if (input.validity.rangeOverflow) {
                                message = 'O valor é muito alto.';
                            } else if (input.validity.stepMismatch) {
                                message = 'O valor não corresponde ao incremento esperado.';
                            } else {
                                message = 'O valor inserido não é válido.';
                            }

                            showTemporaryAlert(message, 'warning');
                            input.focus();
                        };
                    })(), true);
                }
            }
        });

        // Formatador de data para o padrão brasileiro
        function formatarData(input) {
            // Remove qualquer caractere não numérico
            let value = input.value.replace(/\D/g, '');

            // Adiciona as barras automaticamente
            if (value.length > 2 && value.length <= 4) {
                value = value.replace(/^(\d{2})(\d+)/, '$1/$2');
            } else if (value.length > 4) {
                value = value.replace(/^(\d{2})(\d{2})(\d+)/, '$1/$2/$3');
            }

            // Limita a 10 caracteres (dd/mm/aaaa)
            if (value.length > 10) {
                value = value.substring(0, 10);
            }

            input.value = value;
        }

        // Função para aplicar máscara de IP - CORRIGIDA
        function aplicarMascaraIP(input) {
            input.addEventListener('input', function() {
                // Remove tudo que não for número ou ponto
                let value = this.value.replace(/[^0-9.]/g, '');

                // Divide em partes pelos pontos
                let parts = value.split('.');

                // Limita cada parte a 3 dígitos e remove partes vazias desnecessárias
                for (let i = 0; i < parts.length; i++) {
                    if (parts[i].length > 3) {
                        parts[i] = parts[i].substring(0, 3);
                    }
                }

                // Remove pontos extras (máximo 3 pontos)
                if (parts.length > 4) {
                    parts = parts.slice(0, 4);
                }

                // Reconstrói o valor
                this.value = parts.join('.');
            });

            input.addEventListener('blur', function() {
                let value = this.value;

                // Se não tiver pontos e tiver números, não modifica
                if (!value.includes('.') && /^\d+$/.test(value)) {
                    return;
                }

                // Valida formato básico de IP
                let parts = value.split('.');
                let validParts = [];

                for (let i = 0; i < parts.length; i++) {
                    let part = parts[i];
                    if (part !== '' && !isNaN(part) && parseInt(part) <= 255) {
                        validParts.push(part);
                    }
                }

                // Se tiver 4 partes válidas, mantém como está
                if (validParts.length === 4) {
                    this.value = validParts.join('.');
                }
                // Caso contrário, mantém o que foi digitado
            });
        }

        // Função para mostrar alertas temporários - TOTALMENTE CORRIGIDA
        window.showTemporaryAlert = function(message, type = 'info') {
            // Remove alertas existentes
            const existingAlerts = document.querySelectorAll('.alert-fixed');
            existingAlerts.forEach(alert => {
                alert.remove();
            });

            // Cria novo alerta
            const alertDiv = document.createElement('div');
            alertDiv.className = `alert alert-${type} alert-dismissible fade show alert-fixed`;
            alertDiv.innerHTML = `
                ${message}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            `;

            document.body.appendChild(alertDiv);

            // Função para remover o alerta
            function removeAlert() {
                if (alertDiv && alertDiv.parentNode) {
                    alertDiv.classList.add('alert-dismissing');
                    setTimeout(() => {
                        if (alertDiv && alertDiv.parentNode) {
                            alertDiv.remove();
                        }
                    }, 300);
                }
            }

            // Remove automaticamente após 5 segundos
            const autoRemoveTimer = setTimeout(removeAlert, 5000);

            // Remove ao clicar no X
            const closeButton = alertDiv.querySelector('.btn-close');
            if (closeButton) {
                closeButton.addEventListener('click', function() {
                    clearTimeout(autoRemoveTimer);
                    removeAlert();
                });
            }

            // Remove ao clicar no próprio alerta
            alertDiv.addEventListener('click', function() {
                clearTimeout(autoRemoveTimer);
                removeAlert();
            });
        }

        // Funções auxiliares para mensagens em português
        window.showSuccess = function(message) {
            showTemporaryAlert(message, 'success');
        }

        window.showError = function(message) {
            showTemporaryAlert(message, 'danger');
        }

        window.showWarning = function(message) {
            showTemporaryAlert(message, 'warning');
        }

        window.showInfo = function(message) {
            showTemporaryAlert(message, 'info');
        }

        // Função para validar email em português
        window.validateEmail = function(email) {
            const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!re.test(email)) {
                showError('Por favor, insira um email válido.');
                return false;
            }
            return true;
        }

        // Função para validar CPF (se necessário)
        window.validateCPF = function(cpf) {
            cpf = cpf.replace(/\D/g, '');

            if (cpf.length !== 11) {
                showError('CPF deve ter 11 dígitos.');
                return false;
            }

            // Validação básica de CPF
            if (/^(\d)\1{10}$/.test(cpf)) {
                showError('CPF inválido.');
                return false;
            }

            return true;
        }

        // Função para formatar data em português
        window.formatDate = function(date) {
            return new Date(date).toLocaleDateString('pt-BR', {
                day: '2-digit',
                month: '2-digit',
                year: 'numeric'
            });
        }

        // Função para formatar hora em português
        window.formatTime = function(date) {
            return new Date(date).toLocaleTimeString('pt-BR', {
                hour: '2-digit',
                minute: '2-digit'
            });
        }
    </script>
</body>
</html>