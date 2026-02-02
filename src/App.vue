<template>
  <div id="app">
    <Header />
    <DataTable />
  </div>
</template>

<script>
import Header from './components/Header.vue'
import DataTable from './components/DataTable.vue'

export default {
  name: 'App',
  components: {
    Header,
    DataTable
  }
}
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background-color: #f5f5f5;
}

#app {
  min-height: 100vh;
}
</style>
