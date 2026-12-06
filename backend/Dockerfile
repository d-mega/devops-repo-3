FROM golang:1.22-alpine AS builder

WORKDIR /build

# Копирование go.mod и go.sum и выполнение go mod download до копирования исходников ускоряет пересборку при правках кода
COPY go.mod go.sum* ./
RUN go mod download

# Копируем исходный код и собираем статический бинарник без отладочной информации (-s -w)
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /out/app .

FROM gcr.io/distroless/static-debian12:nonroot

WORKDIR /app

# Копируем только готовый бинарник из этапа builder
# Kомпилятор Go остаётся на этапе сборки и не попадает в финальный образ
COPY --from=builder /out/app /app/app

EXPOSE 8080

# ENTRYPOINT задаёт запускаемый бинарник (аргументы при необходимости можно дописать в CMD)
ENTRYPOINT ["/app/app"]