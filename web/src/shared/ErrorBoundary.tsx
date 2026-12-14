import { Component, type ReactNode } from "react";

// A broken page shows what went wrong (and a way back) instead of a blank screen.
export class ErrorBoundary extends Component<{ children: ReactNode; resetKey?: string }, { error: Error | null }> {
  state = { error: null as Error | null };
  static getDerivedStateFromError(error: Error) { return { error }; }
  componentDidUpdate(prev: { resetKey?: string }) { if (prev.resetKey !== this.props.resetKey && this.state.error) this.setState({ error: null }); }
  render() {
    if (!this.state.error) return this.props.children;
    return (
      <div className="empty">
        <p>Something went wrong on this page: <code>{this.state.error.message}</code></p>
        <p><a href="#/overview" onClick={() => this.setState({ error: null })}>Back to the overview</a> · <a href="" onClick={() => location.reload()}>Reload</a></p>
      </div>
    );
  }
}
