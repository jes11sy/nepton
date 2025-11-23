// Обработчики для кнопок
document.addEventListener('DOMContentLoaded', function() {
    const buttons = {
        qst: document.getElementById('qst'),
        tre: document.getElementById('tre'),
        onb: document.getElementById('onb'),
        settings: document.getElementById('settings')
    };

    // Обработчик для кнопки QST
    buttons.qst.addEventListener('click', function() {
        window.location.href = 'verification.html?test=QST';
    });

    // Обработчик для кнопки TRE
    buttons.tre.addEventListener('click', function() {
        window.location.href = 'verification.html?test=TRE';
    });

    // Обработчик для кнопки ONB
    buttons.onb.addEventListener('click', function() {
        window.location.href = 'verification.html?test=ONB';
    });

    // Обработчик для кнопки Настройки
    buttons.settings.addEventListener('click', function() {
        window.location.href = 'settings.html';
    });
});

