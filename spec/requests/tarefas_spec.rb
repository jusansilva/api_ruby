# spec/requests/tarefas_spec.rb
require 'swagger_helper'

RSpec.describe 'Tarefas API', type: :request do
  let(:'server') { 'http://localhost:3000' }

  path '/tarefas' do
    get('listar tarefas') do
      tags 'Tarefas'
      produces 'application/json'

      response(200, 'sucesso') do
        run_test!
      end
    end

    post('criar tarefa') do
      tags 'Tarefas'
      consumes 'application/json'
      parameter name: :tarefa, in: :body, schema: {
        type: :object,
        properties: {
          titulo: { type: :string },
          descricao: { type: :string },
          concluida: { type: :boolean }
        },
        required: [ 'titulo' ]
      }

      response(201, 'criado') do
        let(:tarefa) { { titulo: 'Nova tarefa', descricao: 'Testando RSwag', concluida: false } }
        run_test!
      end
    end
  end

  path '/tarefas/{id}' do
    parameter name: :id, in: :path, type: :string, description: 'ID da tarefa'

    let!(:tarefa_existente) { Tarefa.create(titulo: 'Tarefa para teste', descricao: 'Descrição', concluida: false) }
    let(:id) { tarefa_existente.id }

    put('atualizar tarefa') do
      tags 'Tarefas'
      consumes 'application/json'
      parameter name: :tarefa, in: :body, schema: {
        type: :object,
        properties: {
          titulo: { type: :string },
          descricao: { type: :string },
          concluida: { type: :boolean }
        }
      }

      response(200, 'tarefa atualizada') do
        let(:tarefa) { { titulo: 'Atualizada', descricao: 'Descrição atualizada', concluida: true } }
        run_test!
      end
    end

    patch('atualizar tarefa parcialmente') do
      tags 'Tarefas'
      consumes 'application/json'
      parameter name: :tarefa, in: :body, schema: {
        type: :object,
        properties: {
          titulo: { type: :string },
          descricao: { type: :string },
          concluida: { type: :boolean }
        }
      }

      response(200, 'tarefa atualizada parcialmente') do
        let(:tarefa) { { concluida: true } }
        run_test!
      end
    end

    delete('remover tarefa') do
      tags 'Tarefas'

      response(204, 'tarefa removida') do
        run_test!
      end
    end
  end
end
