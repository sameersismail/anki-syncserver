set shell := ["/bin/sh", "-c"]

secrets_plain := "secrets.auto.tfvars.json"
secrets_enc := "secrets.auto.tfvars.json.age"

encrypt:
    test -f {{secrets_plain}} || (echo "Missing {{secrets_plain}}"; exit 1)
    age -p -o {{secrets_enc}} {{secrets_plain}}
    rm -f {{secrets_plain}}

decrypt:
    test -f {{secrets_enc}} || (echo "Missing {{secrets_enc}}"; exit 1)
    age -d -o {{secrets_plain}} {{secrets_enc}}

clean:
    rm -f {{secrets_plain}}
