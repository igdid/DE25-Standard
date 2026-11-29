[← К оглавлению курса](../../README.md)

# Модуль 5. Platform Designer, HPS и Linux (лабораторные 20–24)

### 20. Platform Designer: interconnect и Avalon-MM

Собрать небольшую систему с clock/reset, interconnect, memory-mapped периферией и простым master/slave. Проверить адресную карту, декодирование, reset и ответ на неверный адрес.

### 21. HPS overview и исходный reference design

Импортировать/собрать совместимый пример Terasic, изучить сгенерированные HPS и FPGA-компоненты, clocks, resets, мосты и назначение DDR. Сначала использовать официальный пример как эталон, не заменять конфигурацию HPS догадками.

### 22. HPS управляет FPGA-регистрами

Из Linux или bare-metal-программы читать/записывать документированный lightweight HPS-to-FPGA bridge и управлять LED/счётчиком. Адреса брать из Platform Designer и device tree/карты памяти для этого образа. Не обращаться к случайным физическим адресам.

### 23. Прерывания и событийная периферия

Добавить IRQ от FPGA-периферии в HPS. Проверить корректность маскирования, очистки pending-флага и повторных событий. Сравнить IRQ с опросом регистра по числу обращений/задержке в прикладном тесте.

### 24. Буферы, кэши и когерентность

Разобрать, где размещены CPU- и FPGA-буферы, когда нужны cache clean/invalidate или некэшируемая область, как работают memory barriers и ownership. Воспроизвести контролируемый тест до и после корректной синхронизации. Не считать `volatile` заменой когерентности.

Если совместимый Linux-образ или HPS toolchain отсутствует, лабораторные 21–24 можно выполнить частично по официальному reference design и симуляционной модели; получение/установка образа зависит от выбранной ревизии и курса.

## Референсы

- [Agilex 5 HPS Component Reference Manual](https://docs.altera.com/r/docs/813752/26.1/hard-processor-system-component-reference-manual-agilextm-5-socs/introduction-to-the-agilextm-5-hard-processor-system-component) — мосты, DDR, прерывания и конфигурация HPS-компонента.
- [Terasic DE25-Standard: руководства и Linux BSP](https://www.terasic.com.tw/cgi-bin/page/archive.pl?CategoryNo=1&Language=English&No=1354&PartNo=4) — образ microSD и материалы для соответствующей ревизии.
- [Platform Designer: Avalon/AXI интерфейсы и interconnect](https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/platform-designer-interface-support)
