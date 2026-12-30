import Foundation
import ComposableArchitecture

@Reducer
struct RemoteTaskFeature {
    
    @Dependency(\.remoteTaskClient) var remoteTaskClient
    enum LoadingPhase: Equatable {
        case ideal
        case loading
        case loaded([RemoteTask])
        case error(String)
    }
    
    @ObservableState
    struct State: Equatable {
        var phase: LoadingPhase = .ideal
    }
    
    enum Action {
        case loadTaskTapped
        case taskLoaded([RemoteTask])
        case taskFailed(String)
        
        case completionTapped(Int)
        case taskTapped(Int)
        case deleteTapped(Int)
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action  in
            switch action {
            case .loadTaskTapped:
                print("issue")
                guard state.phase != .loading else {
                    return .none
                }
                state.phase = .loading
                
                return .run { [remoteTaskClient] send in
                    print("caling api")
                    let tasks = try await remoteTaskClient.fetch()
                    await send(.taskLoaded(tasks))
                } catch: { error, send in
                    await send(.taskFailed(error.localizedDescription))
                }
                
            case .taskLoaded(let tasks):
                state.phase = .loaded(tasks)
                return .none
                    
            case .taskFailed(let errorMessage):
                state.phase = .error(errorMessage)
                return .none
            
            case .deleteTapped(_):
                return .none
            case .completionTapped(_):
                return .none
            case .taskTapped(_):
                return .none
            }
        }
    }
}
