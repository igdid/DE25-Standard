[← К оглавлению курса](../../README.md)

# Модуль 8. Интеграция и выпуск проекта (лабораторные 34–35)

### 34. Сквозная система

Собрать систему: HPS настраивает регистры, DMA переносит буфер, видео-ядро обрабатывает пиксели, HDMI выводит кадр. Добавить статус-регистры, таймауты, reset recovery, счётчики кадров и underrun. При отсутствии дисплея проверять полный тракт по буферу и счётчикам.

### 35. Итоговый проект и техническое ревью

Выбрать собственный проект, например цветовой генератор с фильтром, тестовый видеоплеер из DDR, простой анализатор сигнала с внутренним логированием или HPS-панель управления периферией. Подготовить блок-схему, pin/timing constraints, тест-план, отчёт по ресурсам/частоте, инструкции SRAM-загрузки и список известных ограничений. В отчёте явно подтвердить, что постоянная память и security fuses не программировались.

## Референсы

- [DE25-Standard User Manual и Resource Package](https://www.terasic.com.tw/cgi-bin/page/archive.pl?CategoryNo=1&Language=English&No=1354&PartNo=4) — документация именно для ревизии используемой платы.
- [Quartus Prime Pro User Guides](https://docs.altera.com/r/docs/683641/current) — компиляция, constraints, Programmer, debug и Power Analysis.
- [Agilex 5: Device Security User Guide](https://www.intel.com/content/www/us/en/docs/programmable/813910/current/device-security-user-guide-for-agilex-5.html) — только для чтения; практические работы курса не выполняют provisioning и не записывают eFuse.
