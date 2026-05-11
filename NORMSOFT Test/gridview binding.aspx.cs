using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace NORMSOFT_Test
{
   
    public partial class gridview_binding : System.Web.UI.Page
    {
        string cs = "Data Source=.;Initial Catalog=AddEmployeedb;Integrated Security=true;";
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            if (!IsPostBack)
            {
                bindgrid();
            }

            
        }
        void bindgrid()
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                string query = "SELECT * FROM tbl_addEmployee";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                griddata.DataSource = dt;
                griddata.DataBind();
            }
        
        }

       


        protected void griddata_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            griddata.PageIndex = e.NewPageIndex;
            bindgrid();
        }

        protected void griddata_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            griddata.EditIndex =- 1;
            bindgrid();
        }

        protected void griddata_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            SqlConnection conn = new SqlConnection(cs);
            conn.Open();

            GridViewRow grd = griddata.Rows[e.RowIndex];

            int ID = Convert.ToInt32(griddata.DataKeys[e.RowIndex].Value);

            string Name = ((TextBox)grd.FindControl("txtname")).Text;
            string DateOfBirth = ((TextBox)grd.FindControl("txtdob")).Text;
            string Gender = ((RadioButtonList)grd.FindControl("rblGender")).SelectedValue;
            string Contactno = ((TextBox)grd.FindControl("txtcontact")).Text;
            string Address = ((TextBox)grd.FindControl("txtadd")).Text;
            string Email = ((TextBox)grd.FindControl("txtemail")).Text;

            CheckBoxList cbl = (CheckBoxList)grd.FindControl("cblhobbies");

            string hobbies = "";

            foreach (ListItem item in cbl.Items)
            {
                if (item.Selected)
                {
                    hobbies += item.Text + ",";
                }
            }

            hobbies = hobbies.TrimEnd(',');

            string State = ((DropDownList)grd.FindControl("ddlstate")).SelectedValue;
            string Department = ((DropDownList)grd.FindControl("ddldepartment")).SelectedValue;
            string PinCode = ((TextBox)grd.FindControl("txtpincode")).Text;

            SqlCommand cmd = new SqlCommand(
            "update tbl_addEmployee set Name=@Name,DateOfBirth=@DateOfBirth,Gender=@Gender,Contactno=@Contactno,Address=@Address,Email=@Email,Hobbies=@Hobbies,State=@State,Department=@Department,Pincode=@Pincode where ID=@ID", conn);

            cmd.Parameters.AddWithValue("@ID", ID);
            cmd.Parameters.AddWithValue("@Name", Name);
            cmd.Parameters.AddWithValue("@DateOfBirth", DateOfBirth);
            cmd.Parameters.AddWithValue("@Gender", Gender);
            cmd.Parameters.AddWithValue("@Contactno", Contactno);
            cmd.Parameters.AddWithValue("@Address", Address);
            cmd.Parameters.AddWithValue("@Email", Email);
            cmd.Parameters.AddWithValue("@Hobbies", hobbies);
            cmd.Parameters.AddWithValue("@State", State);
            cmd.Parameters.AddWithValue("@Department", Department);
            cmd.Parameters.AddWithValue("@Pincode", PinCode);

            cmd.ExecuteNonQuery();

            conn.Close();

            griddata.EditIndex = -1;

            bindgrid();
            clear();
        


        }

        protected void griddata_RowEditing(object sender, GridViewEditEventArgs e)
        {
            griddata.EditIndex= e.NewEditIndex;
            bindgrid();
        }

        protected void btnsave_Click(object sender, EventArgs e)
        {
         
            SqlConnection conn = new SqlConnection(cs);

            conn.Open();

            string hobbies = "";

            foreach (ListItem item in cblhobbies.Items)
            {
                if (item.Selected)
                {
                    hobbies += item.Text + ",";
                }
            }

            hobbies = hobbies.TrimEnd(',');

            SqlCommand cmd = new SqlCommand(
            "insert into tbl_addEmployee(Name,DateOfBirth,Gender,Contactno,Address,Email,Hobbies,State,Department,Pincode) values(@Name,@DateOfBirth,@Gender,@Contactno,@Address,@Email,@Hobbies,@State,@Department,@Pincode)", conn);

            cmd.Parameters.AddWithValue("@Name", txtname.Text);
            cmd.Parameters.AddWithValue("@DateOfBirth", txtdob.Text);
            cmd.Parameters.AddWithValue("@Gender", rblgender.SelectedValue);
            cmd.Parameters.AddWithValue("@Contactno", txtcontact.Text);
            cmd.Parameters.AddWithValue("@Address", txtadd.Text);
            cmd.Parameters.AddWithValue("@Email", txtemail.Text);
            cmd.Parameters.AddWithValue("@Hobbies", hobbies);
            cmd.Parameters.AddWithValue("@State", ddlstate.SelectedValue);
            cmd.Parameters.AddWithValue("@Department", ddldept.SelectedValue);
            cmd.Parameters.AddWithValue("@Pincode", txtpincode.Text);

            cmd.ExecuteNonQuery();

            conn.Close();

            bindgrid();
            clear();
        
    }

        protected void griddata_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            SqlConnection conn = new SqlConnection(cs);

            conn.Open();

            int ID = Convert.ToInt32(griddata.DataKeys[e.RowIndex].Value);

            SqlCommand cmd = new SqlCommand("delete from tbl_addEmployee where ID=@ID", conn);

            cmd.Parameters.AddWithValue("@ID", ID);

            cmd.ExecuteNonQuery();

            conn.Close();

            bindgrid();
        }
        void clear()
        { 
            txtname.Text = "";
            txtdob.Text = "";
            rblgender.ClearSelection();
            txtcontact.Text = "";
            txtadd.Text = "";
            txtemail.Text = "";

            foreach (ListItem item in cblhobbies.Items)
            {
                item.Selected = false;
            }

            ddlstate.SelectedIndex = 0;
            ddldept.SelectedIndex = 0;

            txtpincode.Text = "";
        }
    
    
    }
}