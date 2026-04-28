-- clients
CREATE TABLE clients (
  client_id      STRING NOT NULL,
  name           STRING NOT NULL,
  email          STRING,
  city           STRING,            -- 'Scranton'
  state          STRING,            -- 'PA'
  employer       STRING,            -- 'Dunder Mifflin'
  role           STRING,
  risk_profile   STRING,            -- Conservative | Moderate | Aggressive
  kyc_status     STRING,            -- Verified | Pending
  onboarded_date DATE
) USING DELTA;

-- portfolios
CREATE TABLE portfolios (
  portfolio_id   STRING NOT NULL,
  client_id      STRING NOT NULL,
  name           STRING,
  inception_date DATE,
  base_currency  STRING DEFAULT 'USD'
) USING DELTA;

-- holdings (current snapshot)
CREATE TABLE holdings (
  holding_id     STRING NOT NULL,
  portfolio_id   STRING NOT NULL,
  ticker         STRING NOT NULL,
  quantity       DOUBLE,
  avg_cost       DOUBLE,
  as_of_date     DATE
) USING DELTA;

-- transactions
CREATE TABLE transactions (
  txn_id         STRING NOT NULL,
  portfolio_id   STRING NOT NULL,
  ticker         STRING NOT NULL,
  type           STRING,            -- BUY | SELL | DIV
  quantity       DOUBLE,
  price          DOUBLE,
  txn_date       DATE
) USING DELTA;

-- stocks (security master)
CREATE TABLE stocks (
  ticker     STRING NOT NULL,
  name       STRING,
  sector     STRING,
  industry   STRING,
  currency   STRING DEFAULT 'USD',
  exchange   STRING
) USING DELTA;

-- market_history (daily OHLCV)
CREATE TABLE market_history (
  ticker     STRING NOT NULL,
  trade_date DATE   NOT NULL,
  open       DOUBLE,
  high       DOUBLE,
  low        DOUBLE,
  close      DOUBLE,
  volume     BIGINT
) USING DELTA;

-- dividends
CREATE TABLE dividends (
  ticker            STRING NOT NULL,
  ex_date           DATE   NOT NULL,
  pay_date          DATE,
  amount_per_share  DOUBLE,
  currency          STRING DEFAULT 'USD'
) USING DELTA;
