using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NORMSOFT_Test
{
    public partial class addemployee : System.Web.UI.Page
    {
        string cs = "Data Source=.;Initial Catalog=AddEmployeedb;integrated Security=true;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DataTable dt = new DataTable();

                dt.Columns.Add("Id");
                dt.Columns.Add("Name");
                dt.Columns.Add("DateOfBirth");
                dt.Columns.Add("Department");

                Session["emp"] = dt;

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }



        protected void btnaddemployee_Click(object sender, EventArgs e)
        {
            Panel1.Visible = true;
        
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            string hobbies = "";

            if (chkReading.Checked)
                hobbies += "Reading,";

            if (chkTravel.Checked)
                hobbies += "Travel,";

            if (chkSports.Checked)
                hobbies += "Sports,";

            if (chkMusic.Checked)
                hobbies += "Music";

            SqlConnection con = new SqlConnection(cs);
            SqlCommand cmd = new SqlCommand(
           "insert into tbl_addEmployee values(@name,@dob,@gender,@contact,@address,@email,@hobbies,@State,@department,@pincode)", con);

            cmd.Parameters.AddWithValue("@name", txtName.Text);
            cmd.Parameters.AddWithValue("@dob", txtDOB.Text);
            cmd.Parameters.AddWithValue("@gender", rblGender.SelectedValue);
            cmd.Parameters.AddWithValue("@contact", txtContact.Text);
            cmd.Parameters.AddWithValue("@address", txtAddress.Text);
            cmd.Parameters.AddWithValue("@email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@hobbies", hobbies);
            cmd.Parameters.AddWithValue("@State", ddlstate.SelectedValue);
            cmd.Parameters.AddWithValue("@department", ddlDepartment.SelectedValue);
            cmd.Parameters.AddWithValue("@Pincode", txtpincode.Text);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            BindGrid();

            ClearData();

        }
        void BindGrid()
        {
            SqlConnection con = new SqlConnection(cs);

            SqlDataAdapter da = new SqlDataAdapter("select * from tbl_addEmployee", con);

            DataTable dt = new DataTable();

            da.Fill(dt);

            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        void ClearData()
        {
            txtName.Text = "";
            txtDOB.Text = "";
            txtContact.Text = "";
            txtAddress.Text = "";
            txtEmail.Text = "";

            rblGender.ClearSelection();

            chkReading.Checked = false;
            chkTravel.Checked = false;
            chkSports.Checked = false;
            chkMusic.Checked = false;

            ddlstate.SelectedIndex = 0;
            ddlDepartment.SelectedIndex = 0;
        }

        protected void btnClearAll_Click(object sender, EventArgs e)
        {
          

            DataTable dt = (DataTable)Session["emp"];

            if (dt != null)
            {
                dt.Rows.Clear();  

                Session["emp"] = dt;

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
    
    }
   
}