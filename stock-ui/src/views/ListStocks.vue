<template>
  <div class="stock-list">
    <div class="header">
      <h2>Stock Entries</h2>
      <div class="action-buttons">
        <button @click="goBulk" class="btn btn-primary">+ Add Bulk Stock</button>
        <button @click="logoutUser" class="btn btn-secondary">Logout</button>
      </div>
    </div>

    <div class="search-bar">
      <input 
        v-model="search" 
        placeholder="Search by item code, name, location..." 
        @keyup.enter="loadData" 
        class="search-input"
      />
      <button @click="loadData" class="btn btn-search">Search</button>
      <button @click="clearSearch" class="btn btn-clear">Clear</button>
    </div>

    <div class="info-bar">
      <span>Total Records: {{ totalRecords }}</span>
      <span>Showing: {{ showingRecords }}</span>
    </div>

    <div ref="tableEl" class="table-container"></div>
    
    <div v-if="loading" class="loading">Loading data...</div>
  </div>
</template>

<script>
import { TabulatorFull as Tabulator } from "tabulator-tables";
import "tabulator-tables/dist/css/tabulator.min.css";
import api from '../api/axios';
import { mapActions } from 'vuex';

export default {
  name: 'StockList',
  data() {
    return {
      table: null,
      search: '',
      pageSize: 10,
      currentPage: 1,
      loading: false,
      totalRecords: 0,
      allData: [] // Store all data for local pagination
    }
  },
  computed: {
    showingRecords() {
      if (!this.allData.length) return '0';
      const start = (this.currentPage - 1) * this.pageSize + 1;
      const end = Math.min(this.currentPage * this.pageSize, this.totalRecords);
      return `${start}-${end}`;
    }
  },
  mounted() {
    this.initTable();
    this.loadData();
  },
  methods: {
    ...mapActions(['logout']),

    async logoutUser() {
      await this.logout();
      this.$router.push('/login');
    },
    
    goBulk() { 
      this.$router.push('/bulk'); 
    },
    
    initTable() {
      const el = this.$refs.tableEl;
      
      this.table = new Tabulator(el, {
        layout: "fitColumns",
        pagination: true,
        paginationMode: "local", // Changed to local for all data
        paginationSize: this.pageSize,
        paginationSizeSelector: [10, 20, 50, 100],
        data: [],
        columns: [
          { 
            title: "ID", 
            field: "id", 
            width: 80,
            visible: false 
          },
          { 
            title: "Stock No", 
            field: "stock_no", 
            width: 120,
            headerFilter: "input",
            sorter: "number"
          },
          { 
            title: "Item Code", 
            field: "item_code", 
            width: 150,
            headerFilter: "input"
          },
          { 
            title: "Item Name", 
            field: "item_name", 
            width: 200,
            headerFilter: "input"
          },
          { 
            title: "Quantity", 
            field: "quantity", 
            width: 100,
            hozAlign: "right",
            headerFilter: "number",
            sorter: "number"
          },
          { 
            title: "Location", 
            field: "location", 
            width: 150,
            headerFilter: "input"
          },
          { 
            title: "Store", 
            field: "store.name", 
            width: 150,
            headerFilter: "input"
          },
          { 
            title: "In Stock Date", 
            field: "in_stock_date", 
            width: 150,
            sorter: "date",
            formatter: (cell) => {
              const value = cell.getValue();
              return value ? new Date(value).toLocaleDateString() : '';
            },
            headerFilter: "input"
          },
          { 
            title: "Status", 
            field: "status", 
            width: 120,
            headerFilter: "select",
            headerFilterParams: {
              values: {"": "All", "Pending": "Pending", "Approved": "Approved", "Rejected": "Rejected"}
            }
          },
          { 
            title: "Actions", 
            width: 120,
            hozAlign: "center",
            formatter: () => {
              return "<button class='btn-delete'>Delete</button>";
            }, 
            cellClick: (e, cell) => {
              const row = cell.getRow().getData();
              this.deleteRecord(row);
            }
          }
        ],
        rowFormatter: (row) => {
          const data = row.getData();
          if (data.status === 'Pending') {
            row.getElement().style.backgroundColor = '#fff3cd';
          } else if (data.status === 'Approved') {
            row.getElement().style.backgroundColor = '#d4edda';
          } else if (data.status === 'Rejected') {
            row.getElement().style.backgroundColor = '#f8d7da';
          }
        }
      });

      // Listen for page changes
      this.table.on("pageLoaded", (pagination) => {
        this.currentPage = pagination.page;
      });
    },

    async loadData() {
      this.loading = true;
      try {
        // For local pagination, we need to load ALL data first
        const params = {
          page: 1, // Get first page to check total
          size: 1000 // Get large number to fetch all records
        };

        if (this.search.trim()) {
          params.search = this.search.trim();
        }

        console.log('Loading all data with params:', params);
        
        const response = await api.get('/stock-entries', { params });
        const responseData = response.data;
        
        console.log('All data loaded successfully. Total records:', responseData.total);

        // Store all data for local pagination
        this.allData = responseData.data || [];
        this.totalRecords = responseData.total || this.allData.length;

        // Set ALL data to Tabulator for local pagination
        if (this.table) {
          this.table.setData(this.allData);
          
          // Update pagination info
          if (this.table.modules.page) {
            const totalPages = Math.ceil(this.totalRecords / this.pageSize);
            this.table.modules.page.setMaxPage(totalPages);
          }
        }

      } catch (error) {
        console.error('Error loading data:', error);
        alert('Error loading data: ' + (error.response?.data?.message || error.message));
        
        // Set empty data on error
        if (this.table) {
          this.table.setData([]);
        }
        this.allData = [];
        this.totalRecords = 0;
      } finally {
        this.loading = false;
      }
    },

    // Alternative method if you want server-side pagination
    async loadDataServerPagination() {
      this.loading = true;
      try {
        const params = {
          page: this.currentPage,
          size: this.pageSize
        };

        if (this.search.trim()) {
          params.search = this.search.trim();
        }

        console.log('Loading page data with params:', params);
        
        const response = await api.get('/stock-entries', { params });
        const responseData = response.data;
        
        console.log('Page data loaded:', responseData);

        // For server-side pagination, use remote mode
        if (this.table) {
          this.table.setData(responseData.data || []);
          this.totalRecords = responseData.total || 0;
          
          // Update pagination for remote mode
          if (this.table.modules.page) {
            this.table.modules.page.setPage(this.currentPage);
            this.table.modules.page.setMaxPage(responseData.last_page || 1);
          }
        }

      } catch (error) {
        console.error('Error loading data:', error);
        alert('Error loading data: ' + (error.response?.data?.message || error.message));
      } finally {
        this.loading = false;
      }
    },

    async deleteRecord(row) {
      if (!confirm(`Are you sure you want to delete stock entry #${row.stock_no}?`)) {
        return;
      }

      try {
        await api.delete(`/stock-entries/${row.id}`);
        
        alert('Record deleted successfully!');
        
        // Reload all data after deletion to refresh pagination
        this.loadData();
        
      } catch (error) {
        console.error('Delete error:', error);
        alert('Error deleting record: ' + (error.response?.data?.message || error.message));
      }
    },

    clearSearch() {
      this.search = '';
      this.currentPage = 1;
      this.loadData();
    }
  },

  beforeUnmount() {
    if (this.table) {
      this.table.destroy();
    }
  }
}
</script>

<style scoped>
.stock-list {
  padding: 20px;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding: 20px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.header h2 {
  color: #2c3e50;
  margin: 0;
}

.action-buttons {
  display: flex;
  gap: 10px;
}

.search-bar {
  display: flex;
  gap: 10px;
  margin-bottom: 15px;
  padding: 15px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.info-bar {
  display: flex;
  justify-content: space-between;
  margin-bottom: 15px;
  padding: 10px 15px;
  background: #f8f9fa;
  border-radius: 6px;
  font-size: 14px;
  color: #6c757d;
}

.search-input {
  flex: 1;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 14px;
}

.search-input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0,123,255,0.25);
}

.table-container {
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  overflow: hidden;
  min-height: 400px;
}

.loading {
  text-align: center;
  padding: 20px;
  color: #6c757d;
  font-style: italic;
}

.btn {
  padding: 10px 20px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-size: 14px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.btn-primary {
  background-color: #007bff;
  color: white;
}

.btn-primary:hover {
  background-color: #0056b3;
  transform: translateY(-1px);
}

.btn-secondary {
  background-color: #6c757d;
  color: white;
}

.btn-secondary:hover {
  background-color: #545b62;
  transform: translateY(-1px);
}

.btn-search {
  background-color: #28a745;
  color: white;
}

.btn-search:hover {
  background-color: #1e7e34;
}

.btn-clear {
  background-color: #ffc107;
  color: #212529;
}

.btn-clear:hover {
  background-color: #e0a800;
}

:deep(.tabulator) {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

:deep(.tabulator-tableholder) {
  background: white;
}

:deep(.tabulator-header) {
  background: #f8f9fa;
  font-weight: 600;
  color: #2c3e50;
}

:deep(.tabulator-row) {
  border-bottom: 1px solid #dee2e6;
}

:deep(.tabulator-row:hover) {
  background-color: #f8f9fa !important;
}

:deep(.btn-delete) {
  background: #dc3545;
  color: white;
  border: none;
  padding: 6px 12px;
  border-radius: 4px;
  cursor: pointer;
  font-size: 12px;
  transition: background-color 0.3s;
}

:deep(.btn-delete:hover) {
  background: #c82333;
}

:deep(.tabulator-paginator) {
  background: #f8f9fa;
  border-top: 1px solid #dee2e6;
  padding: 10px;
}

:deep(.tabulator-page) {
  background: white;
  border: 1px solid #dee2e6;
  color: #007bff;
  padding: 8px 12px;
  margin: 0 2px;
  border-radius: 4px;
  cursor: pointer;
}

:deep(.tabulator-page.active) {
  background: #007bff;
  color: white;
  border-color: #007bff;
}

:deep(.tabulator-page-size) {
  background: white;
  border: 1px solid #dee2e6;
  border-radius: 4px;
  padding: 5px;
}
</style>