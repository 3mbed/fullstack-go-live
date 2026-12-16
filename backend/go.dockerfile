FROM --platform=linux/amd64 golang:1.27.5

WORKDIR /app

COPY . .

# Download and install dependLencies
RUN go get -d -v ./...

# build the Go app
RUN go build -o api .

EXPOSE 8000

CMD ["./api"]