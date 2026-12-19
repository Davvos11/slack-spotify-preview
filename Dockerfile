FROM ghcr.io/astral-sh/uv:python3.13-alpine@sha256:e7bf1edaf7135c675040863f5c6a42bf7322992c0169623455eef570d6a40a10

WORKDIR /code

COPY pyproject.toml uv.lock ./

# uv doesn't use pip, and scanners flag the packages the base image's pip vendors
RUN uv sync --locked && python -m pip uninstall -y pip

COPY . .

CMD ["uv", "run", "slack.py"]
