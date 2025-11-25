<template>
  <div class="bulk-stock-entry">
    <div class="header">
      <h2>Bulk Stock Entry</h2>
      <div class="action-buttons">
        <button @click="addRow" class="btn btn-primary">+ Add New Record</button>
        <button @click="saveAll" class="btn btn-success" :disabled="!hasValidData">💾 Save All</button>
        <button @click="$router.push('/')" class="btn btn-secondary">← Back to List</button>
      </div>
    </div>

    <div class="table-container">
      <table class="stock-table">
        <thead>
          <tr>
            <th>SR No.</th>
            <th>Stock No</th>
            <th>Item Code*</th>
            <th>Item Name*</th>
            <th>Quantity*</th>
            <th>Location*</th>
            <th>Store*</th>
            <th>In-Stock Date</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="(row, index) in rowData" :key="row.id" :class="{ 'invalid-row': !isRowValid(row) }">
            <td>{{ index + 1 }}</td>
            <td>(Auto)</td>
            <td><input type="text" v-model="row.item_code" placeholder="Enter item code"></td>
            <td><input type="text" v-model="row.item_name" placeholder="Enter item name"></td>
            <td><input type="number" v-model="row.quantity" min="1" placeholder="Qty"></td>
            <td><input type="text" v-model="row.location" placeholder="Enter location"></td>
            <td>
              <select v-model="row.store_id">
                <option value="">Select Store</option>
                <option v-for="store in stores" :key="store.id" :value="store.id">{{ store.name }}</option>
              </select>
            </td>
            <td><input type="date" v-model="row.in_stock_date"></td>
            <td>
              <button @click="deleteRow(row.id)" class="btn-delete" :disabled="rowData.length <= 1">Delete</button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <div class="summary">
      <p>Total Records: {{ rowData.length }} | Valid Records: {{ validRecordCount }}</p>
    </div>
  </div>
</template>

<script>
import api from '../api/axios';

export default {
  name: 'BulkStockEntry',
  data() {
    return {
      rowData: [],
      stores: []
    };
  },
  computed: {
    validRecordCount() {
      return this.rowData.filter(row => this.isRowValid(row)).length;
    },
    hasValidData() {
      return this.validRecordCount > 0;
    }
  },
  async mounted() {
    await this.loadStores();
    this.addRow();
  },
  methods: {
    async loadStores() {
      try {
        const response = await api.get('/stores');
        this.stores = response.data;
      } catch (error) {
        console.error('Error loading stores:', error);
      }
    },
    addRow() {
      this.rowData.push({
        id: Date.now() + Math.random(),
        item_code: '',
        item_name: '',
        quantity: 1,
        location: '',
        store_id: this.stores[0]?.id || '',
        in_stock_date: new Date().toISOString().split('T')[0]
      });
    },
    deleteRow(rowId) {
      if (this.rowData.length > 1) {
        this.rowData = this.rowData.filter(row => row.id !== rowId);
      }
    },
    isRowValid(row) {
      return row.item_code?.trim() && 
             row.item_name?.trim() && 
             row.quantity > 0 && 
             row.location?.trim() && 
             row.store_id;
    },
    async saveAll() {
      const rowsToSave = this.rowData
        .filter(row => this.isRowValid(row))
        .map(row => ({
          item_code: row.item_code.trim(),
          item_name: row.item_name.trim(),
          quantity: parseInt(row.quantity),
          location: row.location.trim(),
          store_id: parseInt(row.store_id),
          in_stock_date: row.in_stock_date || null
        }));

      if (rowsToSave.length === 0) {
        alert('No valid data to save');
        return;
      }

      try {
        const response = await api.post('/stock-entries', { rows: rowsToSave });
        alert(`Successfully saved ${response.data.data.length} records!`);
        this.$router.push('/');
      } catch (error) {
        alert('Error saving data: ' + (error.response?.data?.message || error.message));
      }
    }
  }
};
</script>

<style scoped>
.table-container {
  overflow-x: auto;
}

.stock-table {
  width: 100%;
  border-collapse: collapse;
  background: white;
}

.stock-table th,
.stock-table td {
  border: 1px solid #ddd;
  padding: 8px;
  text-align: left;
}

.stock-table th {
  background: #f8f9fa;
  font-weight: bold;
}

.stock-table input,
.stock-table select {
  width: 100%;
  padding: 5px;
  border: 1px solid #ccc;
  border-radius: 3px;
}

.invalid-row {
  background-color: #ffe6e6;
}

.invalid-row input,
.invalid-row select {
  border-color: #dc3545;
  background-color: #fff3cd;
}

/* Rest of the styles same as above */
</style>