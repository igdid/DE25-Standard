[← К оглавлению курса](../../README.md)

# Модуль 6. DMA и высокопроизводительный обмен (лабораторные 25–28)

В этом курсе **DMA** означает передачу блоков данных между FPGA-периферией/логикой и системной памятью с минимальным участием CPU. Не подразумевается PCIe DMA: базовая DE25-Standard не является PCIe-платой. Конкретный доступный DMA IP и допустимый путь к DDR зависят от версии Quartus, конфигурации HPS/FPGA и reference design. Сначала строится версия с памятью/мостом из установленного design flow, затем уточняется, поддержан ли предлагаемый DMA IP на выбранном устройстве.

### 25. Модель DMA и дескрипторы

До подключения IP реализовать в симуляции простой DMA-контроллер: source, destination, length, start, busy, done, error. Описать выравнивание, границы буфера, запрет переполнения и состояния FSM. Тестбенч сравнивает блоки данных и ловит выход за пределы.

### 26. DMA из FPGA в DDR

Подключить подходящий поддерживаемый master/DMA к доступному пути памяти согласно примеру и документации Altera/Terasic. Передать шаблон из генератора в буфер DDR; HPS проверяет checksum и счётчик завершения. Начать с малых буферов и фиксированных адресов, выделенных программой/ОС.

### 27. DMA из DDR в FPGA и циклический буфер

Передавать известные блоки в периферийный sink или обратно в тестовую логику. Добавить два буфера, ownership-флаги, wrap-around и восстановление после ошибки. Проверять содержимое, sequence number, потерянные/повторённые блоки и timeout.

### 28. Производительность и стресс-тест

Измерить пропускную способность программным таймером HPS и счётчиками FPGA при разных размерах блока. Сравнить DMA с CPU-копированием, учесть cache maintenance, выравнивание, частоту и конкуренцию за DDR. Зафиксировать методику и погрешности; осциллограф не требуется.

## Референсы

- [Agilex 5 HPS Technical Reference Manual: DMA Controller](https://docs.altera.com/r/docs/814346/26.1/hard-processor-system-technical-reference-manual-agilex-5-socs/dma-controller-features) — функции и ограничения встроенного HPS DMA.
- [Agilex 5 HPS Component Reference Manual](https://docs.altera.com/r/docs/813752/current) — интерфейсы HPS-FPGA, DMA request signals и путь к памяти.
- [Platform Designer: memory-mapped и streaming интерфейсы](https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/platform-designer-interface-support)

Проверяйте поддержку конкретного DMA IP и конфигурации в Quartus 26.1 и reference design для своей ревизии платы; общая документация семейства не гарантирует, что каждый вариант IP пригоден для DE25-Standard.
