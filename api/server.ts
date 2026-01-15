import express from "express";
import authRoutes from "./routes/auth.js";
import usersRoutes from "./routes/users.js";
import bookingsRoutes from "./routes/bookings.js";
import propertyRoutes from "./routes/property.js";
import testRoutes from "./routes/test";
import dotenv from "dotenv";
import cors from "cors";
import swaggerUi from "swagger-ui-express";
import swaggerJsdoc from "swagger-jsdoc";

dotenv.config();

const app = express();

const PORT = process.env.PORT || 4000;

// CORS Configuration - Allow frontend to access API
app.use(
  cors({
    origin:
      process.env.NODE_ENV === "production"
        ? process.env.FRONTEND_URL || "https://etnair.com"
        : ["http://localhost:3000", "http://localhost:3001"], // Accept both ports
    credentials: true, // Allow cookies and Authorization headers
    methods: ["GET", "POST", "PUT", "PATCH", "DELETE"],
    allowedHeaders: ["Content-Type", "Authorization"],
  })
);

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use("/auth", authRoutes);
app.use("/users", usersRoutes);
app.use("/bookings", bookingsRoutes);
app.use("/properties", propertyRoutes);
app.use("/", testRoutes);
console.log("test");

const swaggerOptions = {
  definition: {
    openapi: "3.0.0",
    info: {
      title: "ETNAir API",
      version: "1.0.0",
      description: "Documentation de l'API du projet ETNAir",
      contact: {
        name: "Équipe IDV",
      },
    },
    servers: [
      {
        url: `http://localhost:${PORT}`,
        description: "Serveur local",
      },
    ],
    // Configuration pour le cadenas JWT (Bouton "Authorize")
    components: {
      securitySchemes: {
        bearerAuth: {
          type: "http",
          scheme: "bearer",
          bearerFormat: "JWT",
        },
      },
    },
    security: [
      {
        bearerAuth: [],
      },
    ],
  },

  apis: ["./routes/*.ts"],
};

const swaggerDocs = swaggerJsdoc(swaggerOptions);
app.use("/api-docs", swaggerUi.serve, swaggerUi.setup(swaggerDocs));

app.get("/", (req, res) => {
  res.json({ message: "Hello, ETNAir!" });
});

app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
