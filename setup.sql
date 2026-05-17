CREATE TABLE notes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  content text NOT NULL,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE notes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Jeder kann Notizen lesen" ON notes
  FOR SELECT USING (true);

CREATE POLICY "Jeder kann Notizen erstellen" ON notes
  FOR INSERT WITH CHECK (true);
