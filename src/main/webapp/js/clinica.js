// Comportamiento del front que se repite en todas las paginas.
$(function () {

    // 1) Resaltar en el menu lateral la seccion en la que estamos.
    //    Cada link dice en data-paginas que JSP le corresponden
    //    (por ejemplo "Pacientes" cubre verPacientes.jsp y editarPaciente.jsp).
    var pagina = window.location.pathname.split('/').pop() || 'index.jsp';
    $('.sidebar [data-paginas]').each(function () {
        var paginas = ' ' + $(this).data('paginas') + ' ';
        if (paginas.indexOf(' ' + pagina + ' ') !== -1) {
            $(this).closest('.nav-item').addClass('active');
        }
    });

    // 2) Tablas con buscador y paginado, con los textos en espanol.
    if ($('#dataTable').length) {
        $('#dataTable').DataTable({
            pageLength: 10,
            columnDefs: [{ targets: -1, orderable: false, searchable: false }],
            language: {
                lengthMenu: 'Mostrar _MENU_ registros',
                search: 'Buscar:',
                zeroRecords: 'No se encontraron resultados',
                emptyTable: 'Todavía no hay registros cargados',
                info: 'Mostrando _START_ a _END_ de _TOTAL_ registros',
                infoEmpty: 'Sin registros para mostrar',
                infoFiltered: '(filtrado de _MAX_ registros)',
                loadingRecords: 'Cargando...',
                processing: 'Procesando...',
                paginate: {
                    first: 'Primero',
                    last: 'Último',
                    next: 'Siguiente',
                    previous: 'Anterior'
                }
            }
        });
    }

    // 3) Pedir confirmacion antes de eliminar.
    //    Los formularios con data-confirmar muestran ese texto antes de enviarse.
    $(document).on('submit', 'form[data-confirmar]', function () {
        return window.confirm($(this).data('confirmar'));
    });
});
