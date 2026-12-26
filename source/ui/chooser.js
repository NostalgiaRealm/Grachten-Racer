// placeholder until the other editions are in
export async function choose(root, editions) {
  return { edition: editions[0], language: editions[0].languages[0] };
}
